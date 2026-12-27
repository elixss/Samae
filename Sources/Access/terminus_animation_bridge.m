// SPDX-License-Identifier: GPL-3.0-only
//
// One-shot iPhone18,2/24B156 SpringBoard animation speed bridge. The
// RemoteCall implementation is adapted from the locally device-proven
// Terminus Demo, with its source and license retained under terminus/remote.

#import "terminus_bridge.h"
#import "terminus/krw/krw.h"
#import "terminus/remote/duo_milestone.h"
#import "terminus/remote/duo_worker_io.h"

#import <UIKit/UIKit.h>
#import <math.h>
#import <stdatomic.h>
#import <sys/sysctl.h>
#import <sys/time.h>

extern NSObject *SamaeTerminusRunGate(void);
static _Atomic bool gAnimationAttemptedInProcess = false;

static NSString *AnimationSysctlString(const char *name) {
    char value[128] = {0};
    size_t size = sizeof value - 1;
    if (sysctlbyname(name, value, &size, NULL, 0) != 0) return nil;
    return @(value);
}

static NSString *AnimationBootIdentity(void) {
    NSString *session = AnimationSysctlString("kern.bootsessionuuid");
    if (session.length) return session;
    struct timeval boot = {0};
    size_t size = sizeof boot;
    if (sysctlbyname("kern.boottime", &boot, &size, NULL, 0) != 0 ||
        boot.tv_sec <= 0) return nil;
    return [NSString stringWithFormat:@"boot-%lld-%06d",
            (long long)boot.tv_sec, (int)boot.tv_usec];
}

static NSURL *AnimationMarkerURL(void) {
    NSFileManager *files = NSFileManager.defaultManager;
    NSURL *support = [files
        URLsForDirectory:NSApplicationSupportDirectory inDomains:NSUserDomainMask]
        .firstObject;
    if (!support) return nil;
    NSURL *directory = [support URLByAppendingPathComponent:@"Terminus"
                                             isDirectory:YES];
    return [directory URLByAppendingPathComponent:@".animation_remote_call_boot"];
}

static BOOL AnimationPrepareMarkerDirectory(NSURL *marker) {
    NSURL *directory = [marker URLByDeletingLastPathComponent];
    if (![NSFileManager.defaultManager createDirectoryAtURL:directory
                                withIntermediateDirectories:YES
                                                 attributes:@{NSFilePosixPermissions: @0700}
                                                      error:nil]) return NO;
    [directory setResourceValue:@YES forKey:NSURLIsExcludedFromBackupKey
                         error:nil];
    return YES;
}

static BOOL AnimationAlreadyAttempted(NSString *boot) {
    if (atomic_load_explicit(&gAnimationAttemptedInProcess,
                             memory_order_acquire)) return YES;
    NSString *previous = [NSString stringWithContentsOfURL:AnimationMarkerURL()
        encoding:NSUTF8StringEncoding error:nil];
    return boot.length && [previous isEqualToString:boot];
}

static void AnimationError(NSString **error, NSString *message) {
    if (error) *error = message;
    NSLog(@"[Samae Animation] %@", message);
}

@interface SamaeAnimationForegroundMonitor : NSObject {
@public
    atomic_bool active;
    atomic_bool lostForeground;
}
@end

@implementation SamaeAnimationForegroundMonitor
- (void)didBecomeActive:(NSNotification *)notification {
    (void)notification;
    // A round trip through the background does not re-admit a run that
    // already started; the original target/worker snapshot may be stale.
    atomic_store_explicit(&active, true, memory_order_release);
}
- (void)willResignActive:(NSNotification *)notification {
    (void)notification;
    atomic_store_explicit(&active, false, memory_order_release);
    atomic_store_explicit(&lostForeground, true, memory_order_release);
}
@end

static void AnimationStartForegroundMonitor(
    SamaeAnimationForegroundMonitor *monitor) {
    void (^start)(void) = ^{
        BOOL initiallyActive = UIApplication.sharedApplication.applicationState ==
            UIApplicationStateActive;
        atomic_store_explicit(&monitor->active, initiallyActive,
                              memory_order_release);
        atomic_store_explicit(&monitor->lostForeground, !initiallyActive,
                              memory_order_release);
        NSNotificationCenter *center = NSNotificationCenter.defaultCenter;
        [center addObserver:monitor selector:@selector(didBecomeActive:)
                     name:UIApplicationDidBecomeActiveNotification object:nil];
        [center addObserver:monitor selector:@selector(willResignActive:)
                     name:UIApplicationWillResignActiveNotification object:nil];
        [center addObserver:monitor selector:@selector(willResignActive:)
                     name:UIApplicationDidEnterBackgroundNotification object:nil];
    };
    if (NSThread.isMainThread) start();
    else dispatch_sync(dispatch_get_main_queue(), start);
}

static void AnimationStopForegroundMonitor(
    SamaeAnimationForegroundMonitor *monitor) {
    void (^stop)(void) = ^{
        [NSNotificationCenter.defaultCenter removeObserver:monitor];
    };
    if (NSThread.isMainThread) stop();
    else dispatch_sync(dispatch_get_main_queue(), stop);
}

static BOOL AnimationMonitorIsActive(
    SamaeAnimationForegroundMonitor *monitor) {
    return atomic_load_explicit(&monitor->active, memory_order_acquire) &&
        !atomic_load_explicit(&monitor->lostForeground,
                              memory_order_acquire);
}

static UIBackgroundTaskIdentifier AnimationBeginBackgroundTask(void) {
    __block UIBackgroundTaskIdentifier identifier = UIBackgroundTaskInvalid;
    void (^begin)(void) = ^{
        if (UIApplication.sharedApplication.applicationState !=
            UIApplicationStateActive) return;
        identifier = [UIApplication.sharedApplication
            beginBackgroundTaskWithName:@"Samae SpringBoard animation restore"
            expirationHandler:^{
                // Once the target exception is armed, there is no safe
                // cancellation point. This task buys time but cannot promise
                // that iOS will keep a long ANE run alive in the background.
                NSLog(@"[Samae Animation] background time expired; cleanup may require reboot");
            }];
    };
    if (NSThread.isMainThread) begin();
    else dispatch_sync(dispatch_get_main_queue(), begin);
    return identifier;
}

static void AnimationEndBackgroundTask(UIBackgroundTaskIdentifier identifier) {
    if (identifier == UIBackgroundTaskInvalid) return;
    void (^end)(void) = ^{
        [UIApplication.sharedApplication endBackgroundTask:identifier];
    };
    if (NSThread.isMainThread) end();
    else dispatch_sync(dispatch_get_main_queue(), end);
}

bool samae_animation_speed_supported(void) {
#if !defined(__arm64e__)
    return false;
#else
    NSString *machine = AnimationSysctlString("hw.machine");
    NSString *build = AnimationSysctlString("kern.osversion");
    return [machine isEqualToString:@"iPhone18,2"] &&
           [build isEqualToString:@"24B156"] &&
           krw_duo_remotecall_milestone_is_supported();
#endif
}

bool samae_animation_speed_requires_reboot(void) {
    NSString *boot = AnimationBootIdentity();
    return !boot.length || !AnimationMarkerURL() ||
           AnimationAlreadyAttempted(boot);
}

static bool AnimationApplyWithGate(double coefficient, NSString **error,
                                    SamaeAnimationForegroundMonitor *monitor) {
    @synchronized (SamaeTerminusRunGate()) {
        if (!samae_animation_speed_supported()) {
            AnimationError(error,
                @"Live animation speed is supported only on iPhone18,2 / 24B156.");
            return false;
        }
        if (!isfinite(coefficient) || coefficient < 0.25 || coefficient > 2.0) {
            AnimationError(error, @"Choose a coefficient from 0.25 to 2.0.");
            return false;
        }
        NSString *boot = AnimationBootIdentity();
        if (!boot.length) {
            AnimationError(error, @"Cannot identify this boot; no kernel work started.");
            return false;
        }
        if (AnimationAlreadyAttempted(boot)) {
            AnimationError(error,
                @"The SpringBoard RemoteCall was already attempted this boot. Reboot before trying again.");
            return false;
        }
        NSURL *markerURL = AnimationMarkerURL();
        if (!markerURL || !AnimationPrepareMarkerDirectory(markerURL)) {
            AnimationError(error,
                @"Cannot create the protected session marker; no kernel work started.");
            return false;
        }
        NSError *markerError = nil;
        if (![boot writeToURL:markerURL atomically:YES
                  encoding:NSUTF8StringEncoding error:&markerError]) {
            AnimationError(error, [NSString stringWithFormat:
                @"Could not record the one-shot session: %@",
                markerError.localizedDescription ?: @"unknown error"]);
            return false;
        }
        atomic_store_explicit(&gAnimationAttemptedInProcess, true,
                              memory_order_release);

        krw_log_block_t logger = ^(NSString *line) {
            NSLog(@"[Samae Animation] %@", line);
        };
        int init = krw_init(logger);
        if (init == KRWStatusSlideStaged) init = krw_init(logger);
        if (init != KRWStatusOK) {
            NSString *reason = [krw_last_error() copy] ?: @"unknown error";
            int closed = krw_deinit();
            AnimationError(error, [NSString stringWithFormat:
                @"Terminus initialization failed (%d): %@; cleanup=%d. Reboot before retrying.",
                init, reason, closed]);
            return false;
        }

        // Samae's other tools need the file tokens from this same ANE run.
        // Re-running krw_init solely to obtain them would spend the scarce
        // H18 operation budget and can fail under memory pressure.
        NSString *tokenError = nil;
        if (!terminus_consume_cached_tokens() &&
            !terminus_issue_tokens_in_active_session(&tokenError)) {
            int closed = krw_deinit();
            AnimationError(error, [NSString stringWithFormat:
                @"Terminus could not prepare Samae file access: %@ (cleanup=%d). Reboot before retrying.",
                tokenError ?: @"unknown", closed]);
            return false;
        }

        if (!AnimationMonitorIsActive(monitor)) {
            int closed = krw_deinit();
            AnimationError(error, [NSString stringWithFormat:
                @"Samae must be active in the foreground before SpringBoard RemoteCall (cleanup=%d). Reboot before retrying.",
                closed]);
            return false;
        }

        RCDuoWorkerIO io = {.fd = -1};
        NSError *operationError = nil;
        RCDuoWorkerIOPrepareLocalToken();
        dispatch_group_t workerGroup = dispatch_group_create();
        __block BOOL workerClean = NO;
        dispatch_group_async(workerGroup,
                             dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
            workerClean = RCDuoWorkerIOServer();
        });
        BOOL connected = RCDuoWorkerIOConnect(&io, NULL, &operationError);
        BOOL attached = connected &&
            krw_duo_attach_worker_io(&io, &operationError);
        BOOL foregroundAtArm = AnimationMonitorIsActive(monitor);
        if (attached && !foregroundAtArm) {
            operationError = [NSError errorWithDomain:@"SamaeAnimation"
                code:1 userInfo:@{NSLocalizedDescriptionKey:
                    @"Samae left the foreground before SpringBoard RemoteCall"}];
        }
        BOOL applied = attached && foregroundAtArm &&
            krw_duo_remotecall_drag_coefficient(
            coefficient, ^BOOL {
                return AnimationMonitorIsActive(monitor);
            }, logger, &operationError);
        if (attached) krw_duo_detach_worker_io();

        BOOL quarantined = krw_duo_worker_io_quarantined();
        BOOL quiesced = io.fd < 0;
        if (io.fd >= 0 && !quarantined) {
            quiesced = RCDuoWorkerIOQuiesce(&io, &operationError);
            if (quiesced) RCDuoWorkerIOClose(&io);
        }
        // A failed worker drain leaves delayed ANE work in flight. Preserve
        // its objects and require a reboot instead of deinitializing them.
        quarantined = quarantined || !quiesced;
        BOOL workerJoined = NO;
        if (!quarantined) {
            workerJoined = dispatch_group_wait(workerGroup,
                dispatch_time(DISPATCH_TIME_NOW, 210LL * NSEC_PER_SEC)) == 0;
            quarantined = !workerJoined || !workerClean;
        }
        // The worker may still be writing after a timeout. Observe its result
        // only after dispatch_group_wait has joined it.
        const BOOL workerCleanObserved = workerJoined && workerClean;
        int closed = quarantined ? KRWStatusNotReady : krw_deinit();
        BOOL success = applied && !quarantined &&
            closed == KRWStatusOK;
        if (!success) {
            NSString *reason = operationError.localizedDescription ?:
                @"SpringBoard value was not verified";
            AnimationError(error, [NSString stringWithFormat:
                @"Animation update failed: %@ (quarantined=%d, quiesced=%d, worker_joined=%d, worker_clean=%d, cleanup=%d). Reboot before retrying.",
                reason, quarantined, quiesced, workerJoined,
                workerCleanObserved, closed]);
            return false;
        }
        NSLog(@"[Samae Animation] coefficient %.3f verified; reboot resets to stock",
              coefficient);
        return true;
    }
}

bool samae_animation_speed_apply(double coefficient, NSString **error) {
    // UIKit calls and Main Queue synchronization stay outside the Terminus
    // gate. A foreground file operation may hold that gate on Main; doing a
    // dispatch_sync(Main) from inside it would deadlock both paths.
    SamaeAnimationForegroundMonitor *monitor =
        [SamaeAnimationForegroundMonitor new];
    AnimationStartForegroundMonitor(monitor);
    UIBackgroundTaskIdentifier backgroundTask =
        AnimationBeginBackgroundTask();
    if (backgroundTask == UIBackgroundTaskInvalid) {
        AnimationStopForegroundMonitor(monitor);
        AnimationError(error,
            @"Keep Samae open in the foreground before starting animation speed.");
        return false;
    }
    BOOL result = NO;
    @try {
        result = AnimationApplyWithGate(coefficient, error, monitor);
    } @finally {
        AnimationEndBackgroundTask(backgroundTask);
        AnimationStopForegroundMonitor(monitor);
    }
    return result;
}
