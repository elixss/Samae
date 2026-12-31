// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeCallToneAudio.h
//  Device-matched silence for the call-recording disclosure tones.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// True when the audio decodes to nothing above two 16-bit sample steps.
FOUNDATION_EXPORT BOOL SamaeCallToneDataIsSilent(NSData *data, NSString *fileExtension);

/// Builds silence with the original's container, sample rate, channel count and
/// duration. A linear-PCM CAF is zeroed in place; other formats are re-encoded
/// from silence using the original's settings.
FOUNDATION_EXPORT NSData * _Nullable SamaeCallToneSilenceMatching(
    NSData *original, NSString *fileExtension, NSError * _Nullable * _Nullable error);

NS_ASSUME_NONNULL_END
