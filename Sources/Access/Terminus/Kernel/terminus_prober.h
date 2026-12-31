//
//  terminus_prober.h
//  Terminus
//
//  The device details behind the Share Device Info button.
//

#ifndef SAMAETERMINUS_PROBER_H
#define SAMAETERMINUS_PROBER_H

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Device identity and profile status only: model, build, kernel version,
/// CPU subtype, and whether a profile / RemoteCall target exists. Touches no
/// kernel memory, so it is safe on a device Terminus does not support. This is
/// what a contributor needs to pick the right kernelcache.
FOUNDATION_EXPORT NSString *TerminusProberGenerateDeviceInfo(void);

NS_ASSUME_NONNULL_END

#endif /* SAMAETERMINUS_PROBER_H */
