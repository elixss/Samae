//
//  SamaeTerminusStoreTiming.h
//  Samae
//
//  Measures whether a mapped kernel store is visible when Terminus' write
//  primitive returns. The timing is used to replace the fixed 1.2 s settle
//  and 1.5 s unload waits with the device's measured bound when calibration
//  succeeds. Any failure or ambiguity keeps the original fixed waits.
//
//  Adapted from 34306/jinsb tag 1.0.8, jinsb/terminus/krw/krw_ext.{h,m}
//  (GPL-3.0, based on Terminus). See PROVENANCE.txt and THIRD_PARTY_NOTICES.
//

#ifndef SamaeTerminusStoreTimingH
#define SamaeTerminusStoreTimingH

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class KRWContext;

/// Calibrates the store-visibility timing once per process from the frozen
/// acknowledgement cache. `frozen` and `count` describe the same
/// host_statistics64 record; `dataAddress` is the cache's mapped data buffer.
FOUNDATION_EXPORT void SamaeTerminusStoreTimingCalibrate(
    KRWContext *context,
    int32_t flavor,
    uint32_t count,
    uint64_t dataAddress,
    NSData *frozen);

/// Waits for an asynchronous mapped store to become visible. Falls back to
/// `milliseconds` until calibration succeeds.
FOUNDATION_EXPORT void SamaeTerminusStoreTimingSettleAsyncStores(
    unsigned milliseconds);

/// Returns the calibrated unload delay, never more than `fallback`.
FOUNDATION_EXPORT int64_t SamaeTerminusStoreTimingUnloadDelayNS(
    int64_t fallback);

NS_ASSUME_NONNULL_END

#endif /* SamaeTerminusStoreTimingH */
