//
//  SamaeTerminusStoreTiming.m
//  Samae
//
//  Adapted from 34306/jinsb tag 1.0.8 (commit 412cb45),
//  jinsb/terminus/krw/krw_ext.{h,m}. That extension is GPL-3.0 on top of
//  Terminus. The calibration method and its conservative fallbacks are
//  preserved here; only the naming and Samae's VM-statistics limit differ.
//

#import "SamaeTerminusStoreTiming.h"
#import "krw_internal.h"
#import "SamaeTerminusVMStats.h"

#import <mach/mach.h>
#import <mach/mach_host.h>
#import <mach/mach_time.h>
#import <pthread.h>
#import <string.h>
#import <unistd.h>

@interface KRWContext (SamaeStoreTiming)
- (void)releaseObservedLoadResult:(nullable KRWModelLoadResult *)result;
@end

static pthread_mutex_t gStoreTimingLock = PTHREAD_MUTEX_INITIALIZER;
static BOOL gStoresCalibrated;
static BOOL gStoresSynchronous;
static uint64_t gStoreMicroseconds;

static BOOL SamaeStoreTimingState(BOOL *synchronous, uint64_t *microseconds) {
    pthread_mutex_lock(&gStoreTimingLock);
    const BOOL calibrated = gStoresCalibrated;
    if (synchronous) *synchronous = gStoresSynchronous;
    if (microseconds) *microseconds = gStoreMicroseconds;
    pthread_mutex_unlock(&gStoreTimingLock);
    return calibrated;
}

void SamaeTerminusStoreTimingSettleAsyncStores(unsigned milliseconds) {
    unsigned wait = milliseconds;
    BOOL synchronous = NO;
    uint64_t microseconds = 0;
    if (SamaeStoreTimingState(&synchronous, &microseconds)) {
        if (synchronous) {
            wait = 0;
        } else {
            const uint64_t measured = microseconds * 3 / 1000 + 20;
            if (measured < wait) wait = (unsigned)measured;
        }
    }
    if (wait) usleep(wait * 1000);
}

int64_t SamaeTerminusStoreTimingUnloadDelayNS(int64_t fallback) {
    BOOL synchronous = NO;
    uint64_t microseconds = 0;
    if (!SamaeStoreTimingState(&synchronous, &microseconds)) return fallback;
    if (synchronous) return 0;
    const int64_t measured =
        (int64_t)(microseconds * 3 + 20000) * (int64_t)NSEC_PER_USEC;
    return measured < fallback ? measured : fallback;
}

static uint64_t SamaeStoreElapsedMicroseconds(uint64_t start) {
    static mach_timebase_info_data_t timebase;
    if (!timebase.denom) mach_timebase_info(&timebase);
    return (uint64_t)((__uint128_t)(mach_absolute_time() - start) *
        timebase.numer / timebase.denom / 1000);
}

void SamaeTerminusStoreTimingCalibrate(KRWContext *context, int32_t flavor,
                                       uint32_t count, uint64_t dataAddress,
                                       NSData *frozen) {
    if (!context || !frozen) return;
    if ([NSProcessInfo.processInfo.arguments
            containsObject:@"--no-store-calibration"]) return;

    pthread_mutex_lock(&gStoreTimingLock);
    const BOOL already = gStoresCalibrated;
    pthread_mutex_unlock(&gStoreTimingLock);
    if (already) return;

    const size_t window = (size_t)count * sizeof(uint32_t);
    if (flavor <= 0 || count == 0 ||
        count > (uint32_t)SAMAETERMINUS_HOST_VM_INFO64_COUNT ||
        (dataAddress & 7) != 0 || window < 24 || frozen.length != window) {
        return;
    }

    const unsigned trials = 3;
    uint64_t worstMicroseconds = 0;
    unsigned worstPolls = 0;
    unsigned completed = 0;

    for (unsigned trial = 0; trial < trials; ++trial) {
        const size_t offset = window - 8 * (trial + 1);
        uint64_t before = 0;
        memcpy(&before, (const uint8_t *)frozen.bytes + offset, 8);
        if (before == UINT64_MAX) continue;

        KRWModelLoadResult *loadResult = nil;
        NSError *storeError = nil;
        const BOOL issued = [context write64MaxAtAddress:dataAddress + offset
                                                   value:UINT64_MAX
                                              loadResult:&loadResult
                                                   error:&storeError];
        if (!issued) {
            [context releaseObservedLoadResult:loadResult];
            return;
        }

        const uint64_t start = mach_absolute_time();
        unsigned polls = 0;
        BOOL visible = NO;
        uint32_t words[SAMAETERMINUS_HOST_VM_INFO64_COUNT];
        while (!visible) {
            mach_msg_type_number_t got = count;
            ++polls;
            memset(words, 0, sizeof(words));
            if (host_statistics64(mach_host_self(), flavor,
                                  (host_info64_t)words, &got) == KERN_SUCCESS &&
                got == count) {
                uint64_t value = 0;
                memcpy(&value, (const uint8_t *)words + offset, 8);
                visible = value == UINT64_MAX;
            }
            if (visible ||
                SamaeStoreElapsedMicroseconds(start) > 3000000) break;
            usleep(200);
        }
        [context releaseObservedLoadResult:loadResult];
        if (!visible) {
            [context emit:@"KRW store timing inconclusive; keeping fixed waits"];
            return;
        }

        const uint64_t microseconds =
            polls <= 1 ? 0 : SamaeStoreElapsedMicroseconds(start);
        if (microseconds > worstMicroseconds) worstMicroseconds = microseconds;
        if (polls > worstPolls) worstPolls = polls;
        ++completed;
    }

    if (completed != trials) return;
    pthread_mutex_lock(&gStoreTimingLock);
    gStoresSynchronous = worstPolls <= 1;
    gStoreMicroseconds = worstMicroseconds;
    gStoresCalibrated = YES;
    pthread_mutex_unlock(&gStoreTimingLock);

    [context emit:[NSString stringWithFormat:
        @"KRW store timing: worst %llu us over %u stores (%@)",
        (unsigned long long)worstMicroseconds, trials,
        worstPolls <= 1 ? @"visible on return" : @"asynchronous"]];
}
