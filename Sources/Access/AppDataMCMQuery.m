// SPDX-License-Identifier: GPL-3.0-only
// Independent, read-only MCM path -> identifier check for App Data Restore.
// Derived from the container-query interface used by WQ Files. A matching
// preference plist is never treated as identity evidence.

#import <Foundation/Foundation.h>
#import "../Core/CSStore.h"
#import <dlfcn.h>
#import <fcntl.h>
#import <objc/message.h>
#import <stdbool.h>
#import <stdint.h>
#import <sys/stat.h>
#import <string.h>
#import <unistd.h>

typedef void *(*SamaeCQCreate)(void);
typedef void (*SamaeCQSetClass)(void *, uint64_t);
typedef void (*SamaeCQIterate)(void *, bool (^)(void *));
typedef void (*SamaeCQFree)(void *);
typedef const char *(*SamaeCQGetText)(void *);

static NSString *SamaeCanonicalContainerPath(NSString *path) {
    if (![path isKindOfClass:NSString.class] || !path.length) return nil;
    if ([path hasPrefix:@"/var/"]) {
        path = [@"/private" stringByAppendingString:path];
    }
    while (path.length > 1 && [path hasSuffix:@"/"]) {
        path = [path substringToIndex:path.length - 1];
    }
    return path;
}

static void SamaeCheckLSProxy(id proxy, NSString *wanted,
                              NSString *expectedIdentifier,
                              const struct stat *pinned,
                              unsigned *pathHits, unsigned *matches,
                              unsigned *disagreements) {
    if (!proxy || ![proxy respondsToSelector:NSSelectorFromString(@"dataContainerURL")] ||
        ![proxy respondsToSelector:NSSelectorFromString(@"bundleIdentifier")]) return;
    id (*send0)(id, SEL) = (id (*)(id, SEL))objc_msgSend;
    NSURL *url = send0(proxy, NSSelectorFromString(@"dataContainerURL"));
    NSString *identifier = send0(proxy, NSSelectorFromString(@"bundleIdentifier"));
    NSLog(@"[AppDataMCM] LS proxy id=%@ url=%@ id_type=%@ url_type=%@",
          identifier ?: @"-", url ?: @"-",
          identifier ? NSStringFromClass([identifier class]) : @"nil",
          url ? NSStringFromClass([url class]) : @"nil");
    if (![url isKindOfClass:NSURL.class] ||
        ![identifier isKindOfClass:NSString.class]) return;
    NSString *candidate = SamaeCanonicalContainerPath(url.path);
    if (![candidate isEqualToString:wanted]) return;
    ++*pathHits;
    struct stat entry = {0};
    if (lstat(candidate.fileSystemRepresentation, &entry) != 0 ||
        !S_ISDIR(entry.st_mode) || entry.st_dev != pinned->st_dev ||
        entry.st_ino != pinned->st_ino ||
        ![identifier isEqualToString:expectedIdentifier]) {
        ++*disagreements;
        return;
    }
    ++*matches;
}

// LaunchServices is independent of the MCM xattr. On some stock iOS builds
// allInstalledApplications is sandbox-filtered; the direct proxy is tried
// first, and an empty result never weakens the Restore identity gate.
static BOOL SamaeLSRegistryMatches(NSString *wanted,
                                   NSString *expectedIdentifier,
                                   const struct stat *pinned) {
    Class proxyClass = NSClassFromString(@"LSApplicationProxy");
    Class workspaceClass = NSClassFromString(@"LSApplicationWorkspace");
    if (!proxyClass && !workspaceClass) {
        (void)dlopen("/System/Library/Frameworks/MobileCoreServices.framework/MobileCoreServices",
                     RTLD_LAZY | RTLD_LOCAL);
        proxyClass = NSClassFromString(@"LSApplicationProxy");
        workspaceClass = NSClassFromString(@"LSApplicationWorkspace");
    }
    unsigned pathHits = 0, matches = 0, disagreements = 0;
    BOOL directAvailable = NO;
    NSUInteger listed = 0;
    @try {
        SEL directSelector = NSSelectorFromString(@"applicationProxyForIdentifier:");
        if (proxyClass && [proxyClass respondsToSelector:directSelector]) {
            id (*send1)(id, SEL, id) = (id (*)(id, SEL, id))objc_msgSend;
            id proxy = send1(proxyClass, directSelector, expectedIdentifier);
            directAvailable = proxy != nil;
            SamaeCheckLSProxy(proxy, wanted, expectedIdentifier, pinned,
                              &pathHits, &matches, &disagreements);
        }
        SEL defaultSelector = NSSelectorFromString(@"defaultWorkspace");
        SEL appsSelector = NSSelectorFromString(@"allInstalledApplications");
        if (workspaceClass && [workspaceClass respondsToSelector:defaultSelector]) {
            id (*send0)(id, SEL) = (id (*)(id, SEL))objc_msgSend;
            id workspace = send0(workspaceClass, defaultSelector);
            if ([workspace respondsToSelector:appsSelector]) {
                id apps = send0(workspace, appsSelector);
                if ([apps isKindOfClass:NSArray.class]) {
                    listed = [(NSArray *)apps count];
                    if (listed <= 4096) {
                        for (id app in (NSArray *)apps) {
                            SamaeCheckLSProxy(app, wanted,
                                              expectedIdentifier, pinned,
                                              &pathHits, &matches,
                                              &disagreements);
                        }
                    } else {
                        // Do not iterate an unexpectedly large or corrupt list.
                        ++disagreements;
                    }
                }
            }
        }
    } @catch (NSException *exception) {
        NSLog(@"[AppDataMCM] LaunchServices exception=%@", exception.reason);
        return NO;
    }
    NSLog(@"[AppDataMCM] LS direct=%d listed=%lu path_hits=%u id_matches=%u disagreements=%u",
          directAvailable, (unsigned long)listed, pathHits, matches,
          disagreements);
    return matches > 0 && disagreements == 0;
}

static uint32_t SamaeReadU32(const uint8_t *address) {
    uint32_t result = 0;
    memcpy(&result, address, sizeof result);
    return result;
}

// Read the current LaunchServices store through every actual ancestor without
// following a link. The store is merely an independent identity witness; an
// inability to read a stable copy refuses Restore.
static NSData *SamaeReadStableLSStore(NSString *path) {
    path = SamaeCanonicalContainerPath(path);
    if (![path hasPrefix:@"/private/var/"] || path.length >= 4096) return nil;
    NSArray<NSString *> *parts = [path componentsSeparatedByString:@"/"];
    int parent = open("/", O_SEARCH | O_DIRECTORY | O_CLOEXEC);
    if (parent < 0) return nil;
    int file = -1;
    for (NSUInteger index = 0; index < parts.count; ++index) {
        NSString *part = parts[index];
        if (!part.length) continue;
        if ([part isEqualToString:@"."] || [part isEqualToString:@".."] ||
            [part rangeOfString:@"\0"].location != NSNotFound) {
            close(parent);
            return nil;
        }
        BOOL leaf = index == parts.count - 1;
        int next = openat(parent, part.fileSystemRepresentation,
                          (leaf ? O_RDONLY : O_SEARCH | O_DIRECTORY) |
                          O_NOFOLLOW | O_CLOEXEC);
        close(parent);
        if (next < 0) return nil;
        if (leaf) { file = next; break; }
        parent = next;
    }
    if (file < 0) { close(parent); return nil; }
    struct stat before = {0}, after = {0};
    if (fstat(file, &before) != 0 || !S_ISREG(before.st_mode) ||
        before.st_size < 0x1000 || before.st_size > 64 * 1024 * 1024) {
        close(file);
        return nil;
    }
    NSMutableData *data = [NSMutableData dataWithLength:(NSUInteger)before.st_size];
    if (!data) { close(file); return nil; }
    size_t readBytes = 0, needed = (size_t)before.st_size;
    while (readBytes < needed) {
        ssize_t amount = pread(file,
            (uint8_t *)data.mutableBytes + readBytes, needed - readBytes,
            (off_t)readBytes);
        if (amount <= 0) { close(file); return nil; }
        readBytes += (size_t)amount;
    }
    BOOL stable = fstat(file, &after) == 0 && S_ISREG(after.st_mode) &&
        before.st_dev == after.st_dev && before.st_ino == after.st_ino &&
        before.st_size == after.st_size &&
        before.st_mtimespec.tv_sec == after.st_mtimespec.tv_sec &&
        before.st_mtimespec.tv_nsec == after.st_mtimespec.tv_nsec;
    close(file);
    if (!stable) return nil;
    const uint8_t *bytes = data.bytes;
    if (data.length < 0x64 || memcmp(bytes, "bdsl\x02", 5) != 0 ||
        (SamaeReadU32(bytes + 20) & UINT32_C(0x40000000)) == 0) return nil;
    return data;
}

// The exact iOS 27.2 Bundle record has size 0x25c, identifier at +0x0c,
// an identical reference at +0x18 followed by kind=2, and its app-data
// container reference at +0x6c. These offsets are the 27.2 layout documented
// by WQLaunchServices; any different layout refuses instead of guessing.
static BOOL SamaeCSStoreRegistryMatches(NSString *wanted,
                                        NSString *expectedIdentifier,
                                        const struct stat *pinned) {
    NSString *storePath = [CSStore.shared.storePath copy];
    if (!storePath.length || !expectedIdentifier.length || !wanted.length) {
        NSLog(@"[AppDataMCM] CSStore path or identifier unavailable");
        return NO;
    }
    NSLog(@"[AppDataMCM] CSStore source=%@", storePath);
    NSData *store = SamaeReadStableLSStore(storePath);
    if (!store) {
        NSLog(@"[AppDataMCM] CSStore could not be read as a stable v2 file");
        return NO;
    }
    const uint8_t *bytes = store.bytes;
    const size_t count = store.length;
    NSData *identifierBytes = [expectedIdentifier dataUsingEncoding:NSUTF8StringEncoding];
    NSData *wantedBytes = [wanted dataUsingEncoding:NSUTF8StringEncoding];
    NSString *alias = [wanted hasPrefix:@"/private/var/"] ?
        [wanted substringFromIndex:@"/private".length] : wanted;
    NSData *aliasBytes = [alias dataUsingEncoding:NSUTF8StringEncoding];
    NSData *wantedSlash = [[wanted stringByAppendingString:@"/"]
        dataUsingEncoding:NSUTF8StringEncoding];
    NSData *aliasSlash = [[alias stringByAppendingString:@"/"]
        dataUsingEncoding:NSUTF8StringEncoding];
    if (!identifierBytes.length || !wantedBytes.length) return NO;
    NSArray<NSData *> *pathOptions = @[wantedBytes, aliasBytes,
                                      wantedSlash, aliasSlash];
    NSMutableSet<NSNumber *> *identifierIDs = [NSMutableSet new];
    NSMutableSet<NSNumber *> *pathIDs = [NSMutableSet new];
    for (size_t offset = 0; offset + 8 < count; offset += 4) {
        uint32_t sid = SamaeReadU32(bytes + offset);
        if (!sid || sid >= UINT32_C(0x01000000)) continue;
        uint32_t length = SamaeReadU32(bytes + offset + 4);
        if (!length || length >= 0x400 || length >= count - offset - 8 ||
            (length % 4 && bytes[offset + 8 + length] != 0) ||
            memchr(bytes + offset + 8, 0, length)) continue;
        const uint8_t *value = bytes + offset + 8;
        if (length == identifierBytes.length &&
            memcmp(value, identifierBytes.bytes, length) == 0) {
            [identifierIDs addObject:@(sid)];
        }
        for (NSData *pathBytes in pathOptions) {
            if (length == pathBytes.length &&
                memcmp(value, pathBytes.bytes, length) == 0) {
                [pathIDs addObject:@(sid)];
            }
        }
        if (identifierIDs.count > 16 || pathIDs.count > 16) return NO;
    }
    unsigned records = 0, matching = 0, disagreements = 0;
    if (identifierIDs.count && pathIDs.count) {
        for (size_t offset = 0; offset + 8 + 0x25c <= count; offset += 4) {
            if (SamaeReadU32(bytes + offset + 4) != 0x25c) continue;
            const uint8_t *record = bytes + offset + 8;
            uint32_t idRef = SamaeReadU32(record + 0x0c);
            if ((idRef & 3) ||
                ![identifierIDs containsObject:@(idRef >> 2)]) continue;
            if (SamaeReadU32(record + 0x18) != idRef ||
                SamaeReadU32(record + 0x1c) != 2) continue;
            ++records;
            uint32_t pathRef = SamaeReadU32(record + 0x6c);
            if ((pathRef & 3) ||
                ![pathIDs containsObject:@(pathRef >> 2)]) {
                ++disagreements;
            } else {
                ++matching;
            }
            if (records > 64) return NO;
        }
    }
    struct stat current = {0};
    BOOL pinnedStillMatches = lstat(wanted.fileSystemRepresentation,
                                   &current) == 0 &&
        S_ISDIR(current.st_mode) && current.st_dev == pinned->st_dev &&
        current.st_ino == pinned->st_ino;
    NSLog(@"[AppDataMCM] CSStore size=%lu id_units=%lu path_units=%lu records=%u matching=%u disagreements=%u pinned=%d",
          (unsigned long)count, (unsigned long)identifierIDs.count,
          (unsigned long)pathIDs.count, records, matching, disagreements,
          pinnedStillMatches);
    return pinnedStillMatches && records > 0 && matching > 0 &&
        disagreements == 0;
}

int samae_appdata_mcm_query_matches(const char *path,
                                    const char *expectedIdentifier,
                                    int pinnedDirectoryFD) {
    if (!path || !expectedIdentifier || pinnedDirectoryFD < 0) return 0;
    struct stat pinned = {0}, current = {0};
    if (fstat(pinnedDirectoryFD, &pinned) != 0 || !S_ISDIR(pinned.st_mode) ||
        lstat(path, &current) != 0 || !S_ISDIR(current.st_mode) ||
        current.st_dev != pinned.st_dev || current.st_ino != pinned.st_ino) {
        return 0;
    }
    void *library = dlopen("/usr/lib/system/libsystem_containermanager.dylib",
                           RTLD_NOW | RTLD_LOCAL);
    if (!library) {
        NSLog(@"[AppDataMCM] container manager library unavailable");
        return 0;
    }
    SamaeCQCreate create = (SamaeCQCreate)dlsym(library, "container_query_create");
    SamaeCQSetClass setClass = (SamaeCQSetClass)dlsym(library, "container_query_set_class");
    SamaeCQIterate iterate = (SamaeCQIterate)dlsym(library, "container_query_iterate_results_sync");
    SamaeCQFree freeQuery = (SamaeCQFree)dlsym(library, "container_query_free");
    SamaeCQGetText getPath = (SamaeCQGetText)dlsym(library, "container_object_get_path");
    SamaeCQGetText getIdentifier = (SamaeCQGetText)dlsym(library, "container_object_get_identifier");
    if (!getIdentifier) getIdentifier = (SamaeCQGetText)dlsym(library, "container_result_get_identifier");
    if (!create || !setClass || !iterate || !freeQuery || !getPath || !getIdentifier) {
        NSLog(@"[AppDataMCM] query symbols missing create=%d class=%d iterate=%d free=%d path=%d identifier=%d",
              create != NULL, setClass != NULL, iterate != NULL,
              freeQuery != NULL, getPath != NULL, getIdentifier != NULL);
        dlclose(library);
        return 0;
    }
    NSString *wanted = [NSString stringWithUTF8String:path];
    if (!wanted.length) { dlclose(library); return 0; }
    __block unsigned matches = 0;
    __block unsigned disagreements = 0;
    const uint64_t classes[] = {0, 2, 5, 7, 8, 10, 11, 13};
    for (size_t i = 0; i < sizeof(classes) / sizeof(classes[0]); ++i) {
        void *query = create();
        if (!query) {
            NSLog(@"[AppDataMCM] class %llu query_create failed", classes[i]);
            continue;
        }
        __block unsigned results = 0;
        __block unsigned missingText = 0;
        __block unsigned pathHits = 0;
        __block NSString *sample = nil;
        __block NSString *sameUUID = nil;
        const unsigned beforeMatches = matches;
        const unsigned beforeDisagreements = disagreements;
        @try {
            setClass(query, classes[i]);
            iterate(query, ^bool(void *object) {
                results++;
                const char *rawPath = object ? getPath(object) : NULL;
                const char *rawID = object ? getIdentifier(object) : NULL;
                if (!rawPath || !rawID) { missingText++; return true; }
                NSString *candidate = [NSString stringWithUTF8String:rawPath];
                if (!sample) sample = candidate;
                if ([candidate hasPrefix:@"/var/"]) {
                    candidate = [@"/private" stringByAppendingString:candidate];
                }
                if (!sameUUID && [candidate.lastPathComponent isEqualToString:wanted.lastPathComponent]) {
                    sameUUID = candidate;
                }
                if (![candidate isEqualToString:wanted]) return true;
                pathHits++;
                struct stat entry = {0};
                if (lstat(candidate.fileSystemRepresentation, &entry) != 0 ||
                    !S_ISDIR(entry.st_mode) || entry.st_dev != pinned.st_dev ||
                    entry.st_ino != pinned.st_ino) {
                    disagreements++;
                    return true;
                }
                if (strcmp(rawID, expectedIdentifier) == 0) matches++;
                else disagreements++;
                return true;
            });
        } @catch (NSException *exception) {
            NSLog(@"[AppDataMCM] class %llu exception=%@", classes[i], exception.reason);
        } @finally {
            freeQuery(query);
        }
        NSLog(@"[AppDataMCM] class %llu results=%u missing=%u path_hits=%u id_matches=%u disagreements=%u sample=%@ same_uuid=%@",
              classes[i], results, missingText, pathHits,
              matches - beforeMatches, disagreements - beforeDisagreements,
              sample ?: @"-", sameUUID ?: @"-");
    }
    dlclose(library);
    if (lstat(path, &current) != 0 || !S_ISDIR(current.st_mode) ||
        current.st_dev != pinned.st_dev || current.st_ino != pinned.st_ino) {
        return 0;
    }
    // The same object may appear in more than one query class. Such duplicate
    // path/id answers count as one mapping; any contradictory answer refuses.
    NSLog(@"[AppDataMCM] final expected=%s path=%s matches=%u disagreements=%u",
          expectedIdentifier, path, matches, disagreements);
    if (disagreements) return 0;
    if (matches) return 1;
    NSString *expected = [NSString stringWithUTF8String:expectedIdentifier];
    if (!expected.length) return 0;
    if (SamaeLSRegistryMatches(wanted, expected, &pinned)) return 1;
    return SamaeCSStoreRegistryMatches(wanted, expected, &pinned) ? 1 : 0;
}
