// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeStatusBarLive.m
//  Publishes the stored StatusBarOverrides.archive through SystemStatus so the
//  live override domain replaces, rather than merges with, the previous record.
//

#import "SamaeStatusBarLive.h"

#import <dispatch/dispatch.h>
#import <dlfcn.h>
#import <objc/message.h>
#import <objc/runtime.h>

static NSString * const SamaeStatusBarLiveErrorDomain = @"SamaeStatusBarLiveError";
/// SpringBoard and CoreSimulatorBridge keep their publisher alive for the
/// process lifetime. Releasing our last reference lets the server remove this
/// publisher client, which can drop the live data before SpringBoard restarts.
static id gSamaeStatusBarPublisher = nil;

/// Placeholder for SpringBoard's _SBSystemStatusStatusBarOverridesArchiveRecord.
/// The archive contains an actual STStatusBarData under "statusBarData"; only
/// the wrapper class lives in SpringBoard, so map just that class to this
/// decoder while SystemStatus supplies the real data and entry classes.
@interface SamaeStatusBarLiveArchiveRecord : NSObject <NSSecureCoding>
@property (nonatomic, strong, nullable) id statusBarData;
@end

@implementation SamaeStatusBarLiveArchiveRecord

+ (BOOL)supportsSecureCoding {
    return YES;
}

- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super init];
    if (self) {
        Class barClass = NSClassFromString(@"STStatusBarData");
        if (barClass) {
            _statusBarData = [coder decodeObjectOfClass:barClass
                                                forKey:@"statusBarData"];
        }
    }
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder {
    if (self.statusBarData) {
        [coder encodeObject:self.statusBarData forKey:@"statusBarData"];
    }
}

@end

static NSError *SamaeStatusBarLiveMakeError(NSString *message) {
    return [NSError errorWithDomain:SamaeStatusBarLiveErrorDomain
                               code:1
                           userInfo:@{NSLocalizedDescriptionKey: message}];
}

static BOOL SamaeStatusBarLoadSystemStatus(NSError **error) {
    if (NSClassFromString(@"STStatusBarOverridesStatusDomainPublisher") &&
        NSClassFromString(@"STStatusBarOverridesStatusDomainData") &&
        NSClassFromString(@"STStatusBarData")) {
        return YES;
    }
    void *handle = dlopen("/System/Library/PrivateFrameworks/SystemStatus.framework/SystemStatus",
                          RTLD_NOW);
    if (handle &&
        NSClassFromString(@"STStatusBarOverridesStatusDomainPublisher") &&
        NSClassFromString(@"STStatusBarOverridesStatusDomainData") &&
        NSClassFromString(@"STStatusBarData")) {
        return YES;
    }
    if (error) {
        *error = SamaeStatusBarLiveMakeError(
            @"SystemStatus.framework is unavailable on this iOS build.");
    }
    return NO;
}

typedef CFTypeRef (*SamaeSecTaskCopyEntitlement)(CFTypeRef, CFStringRef, CFTypeRef *);

static BOOL SamaeStatusBarEntitlementHasDomain(
    CFTypeRef task, SamaeSecTaskCopyEntitlement copyValue, CFStringRef key) {
    BOOL found = NO;
    CFTypeRef domains = copyValue(task, key, NULL);
    if (domains) {
        if (CFGetTypeID(domains) == CFArrayGetTypeID()) {
            CFArrayRef values = (CFArrayRef)domains;
            for (CFIndex i = 0; i < CFArrayGetCount(values); i++) {
                CFTypeRef value = CFArrayGetValueAtIndex(values, i);
                if (CFGetTypeID(value) == CFStringGetTypeID() &&
                    CFStringCompare((CFStringRef)value,
                                    CFSTR("status-bar-overrides"),
                                    kCFCompareCaseInsensitive) == kCFCompareEqualTo) {
                    found = YES;
                    break;
                }
            }
        }
        CFRelease(domains);
    }
    return found;
}

/// SystemStatus accepts the live status-bar override from this process only
/// when the signed app carries both the domain and UIKit permissions. Without
/// them setData can return without affecting the live domain, so never treat
/// it as a successful refresh.
static BOOL SamaeStatusBarHasPublisherEntitlement(void) {
    void *security = dlopen("/System/Library/Frameworks/Security.framework/Security",
                            RTLD_NOW);
    if (!security) return NO;
    CFTypeRef (*createFromSelf)(CFAllocatorRef) =
        dlsym(security, "SecTaskCreateFromSelf");
    SamaeSecTaskCopyEntitlement copyValue =
        dlsym(security, "SecTaskCopyValueForEntitlement");
    if (!createFromSelf || !copyValue) return NO;

    CFTypeRef task = createFromSelf(kCFAllocatorDefault);
    if (!task) return NO;
    BOOL hasDomain = SamaeStatusBarEntitlementHasDomain(task, copyValue,
        CFSTR("com.apple.systemstatus.publisher.domains"));
    BOOL hasClientDomain = SamaeStatusBarEntitlementHasDomain(task, copyValue,
        CFSTR("com.apple.systemstatus.domains"));
    BOOL hasUIKitOverride = NO;
    CFTypeRef allow = copyValue(task,
        CFSTR("com.apple.UIKit.status-bar-override-allow"), NULL);
    if (allow) {
        if (CFGetTypeID(allow) == CFBooleanGetTypeID()) {
            hasUIKitOverride = CFBooleanGetValue((CFBooleanRef)allow);
        }
        CFRelease(allow);
    }
    CFRelease(task);
    return hasDomain && hasClientDomain && hasUIKitOverride;
}

static id SamaeStatusBarDecodeArchive(NSData *data, NSError **error) {
    NSError *decodeError = nil;
    NSKeyedUnarchiver *unarchiver =
        [[NSKeyedUnarchiver alloc] initForReadingFromData:data error:&decodeError];
    if (!unarchiver) {
        if (error) {
            *error = decodeError ?: SamaeStatusBarLiveMakeError(
                @"The status-bar archive could not be opened.");
        }
        return nil;
    }
    unarchiver.requiresSecureCoding = YES;
    unarchiver.decodingFailurePolicy = NSDecodingFailurePolicySetErrorAndReturn;
    [unarchiver setClass:SamaeStatusBarLiveArchiveRecord.class
            forClassName:@"_SBSystemStatusStatusBarOverridesArchiveRecord"];
    SamaeStatusBarLiveArchiveRecord *record =
        [unarchiver decodeObjectOfClass:SamaeStatusBarLiveArchiveRecord.class
                                 forKey:NSKeyedArchiveRootObjectKey];
    [unarchiver finishDecoding];
    if (unarchiver.error || !record.statusBarData) {
        if (error) {
            *error = unarchiver.error ?: SamaeStatusBarLiveMakeError(
                @"The status-bar archive did not contain STStatusBarData.");
        }
        return nil;
    }
    return record.statusBarData;
}

BOOL SamaeStatusBarPublishLiveArchive(NSString *archivePath, NSError **error) {
    // Do not wrap this body in @autoreleasepool. The NSError returned through
    // the out parameter must outlive this call; a local pool drained it and made
    // reset/restore crash when the live refresh failed.
    NSError *localError = nil;
    if (!SamaeStatusBarLoadSystemStatus(&localError)) {
        if (error) *error = localError;
        return NO;
    }
    if (!SamaeStatusBarHasPublisherEntitlement()) {
        if (error) {
            *error = SamaeStatusBarLiveMakeError(
                @"The signed app lacks the status-bar publisher entitlements. "
                @"The signing profile must grant "
                @"com.apple.systemstatus.domains and "
                @"com.apple.systemstatus.publisher.domains for "
                @"status-bar-overrides and "
                @"com.apple.UIKit.status-bar-override-allow.");
        }
        return NO;
    }

    Class publisherClass =
        NSClassFromString(@"STStatusBarOverridesStatusDomainPublisher");
    Class dataClass =
        NSClassFromString(@"STStatusBarOverridesStatusDomainData");
    if (!publisherClass || !dataClass) {
        if (error) {
            *error = SamaeStatusBarLiveMakeError(
                @"The status-bar-overrides publisher is unavailable.");
        }
        return NO;
    }

    id publisher = nil;
    @synchronized(publisherClass) {
        if (!gSamaeStatusBarPublisher) {
            gSamaeStatusBarPublisher = [[publisherClass alloc] init];
        }
        publisher = gSamaeStatusBarPublisher;
    }
    if (!publisher) {
        if (error) {
            *error = SamaeStatusBarLiveMakeError(
                @"Could not create the status-bar-overrides publisher.");
        }
        return NO;
    }

    SEL emptySelector = NSSelectorFromString(@"emptyData");
    if (![publisherClass respondsToSelector:emptySelector]) {
        if (error) {
            *error = SamaeStatusBarLiveMakeError(
                @"The status-bar-overrides publisher has no empty data.");
        }
        return NO;
    }
    id payload = ((id (*)(id, SEL))objc_msgSend)((id)publisherClass, emptySelector);

    if (archivePath.length > 0) {
        NSData *data = [NSData dataWithContentsOfFile:archivePath];
        if (!data.length) {
            if (error) {
                *error = SamaeStatusBarLiveMakeError(
                    @"The status-bar archive is missing or empty.");
            }
            return NO;
        }
        id statusBarData = SamaeStatusBarDecodeArchive(data, &localError);
        if (!statusBarData) {
            if (error) *error = localError;
            return NO;
        }
        SEL initializer = NSSelectorFromString(@"initWithCustomOverrides:");
        if (![dataClass instancesRespondToSelector:initializer]) {
            if (error) {
                *error = SamaeStatusBarLiveMakeError(
                    @"The status-bar domain data cannot carry custom overrides.");
            }
            return NO;
        }
        id allocated = [dataClass alloc];
        payload = ((id (*)(id, SEL, id))objc_msgSend)(
            allocated, initializer, statusBarData);
        if (!payload) {
            if (error) {
                *error = SamaeStatusBarLiveMakeError(
                    @"The status-bar domain data could not be created.");
            }
            return NO;
        }
    }

    SEL updateSelector = NSSelectorFromString(@"setData:completion:");
    if (![publisher respondsToSelector:updateSelector]) {
        if (error) {
            *error = SamaeStatusBarLiveMakeError(
                @"The status-bar-overrides publisher cannot update live data.");
        }
        return NO;
    }

    dispatch_semaphore_t completion = dispatch_semaphore_create(0);
    void (^done)(void) = ^{
        dispatch_semaphore_signal(completion);
    };
    IMP update = [publisher methodForSelector:updateSelector];
    ((void (*)(id, SEL, id, void (^)(void)))update)(
        publisher, updateSelector, payload, done);

    long result = dispatch_semaphore_wait(
        completion, dispatch_time(DISPATCH_TIME_NOW, 3 * NSEC_PER_SEC));
    if (result != 0) {
        if (error) {
            *error = SamaeStatusBarLiveMakeError(
                @"SystemStatus did not accept the live status-bar update. "
                @"The signing profile must grant "
                @"com.apple.systemstatus.publisher.domains for "
                @"status-bar-overrides.");
        }
        return NO;
    }
    return YES;
}
