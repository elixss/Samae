// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeCallToneAudio.m
//  Audio-matched silence, CAF PCM zeroing and decoded read-back checks follow
//  Regitela by ichitaso (GPL-3.0), which credits AirBeep by LinkPass888
//  (GPL-3.0) and AirliftSilence by YiHoooong (MIT) for the call-tone idea,
//  file list and read-back check.
//

#import "SamaeCallToneAudio.h"

#import <AVFoundation/AVFoundation.h>
#import <math.h>
#import <string.h>

static NSString * const SamaeCallToneErrorDomain = @"SamaeCallTone";

// About two steps of 16-bit audio. AAC of digital silence decodes to exact
// zeros, so a real tone is far above this.
static const float kSamaeCallToneSilentPeak = 2.0f / 32768.0f;

static NSError *SamaeCallToneError(NSInteger code, NSString *message) {
    return [NSError errorWithDomain:SamaeCallToneErrorDomain
                               code:code
                           userInfo:@{NSLocalizedDescriptionKey: message}];
}

static NSString *SamaeCallToneTempPath(NSString *fileExtension) {
    NSString *name = [NSString stringWithFormat:@"calltone-%@.%@",
                      [[NSUUID UUID] UUIDString], fileExtension];
    return [NSTemporaryDirectory() stringByAppendingPathComponent:name];
}

static void SamaeCallToneRemoveTemp(NSString *path) {
    if (path.length) [[NSFileManager defaultManager] removeItemAtPath:path error:nil];
}

// Minimal CAF reader: finds 'desc' and 'data' and zeroes linear PCM samples.
// CAF integer PCM is always signed, so zero bytes are silence for integer and
// float. The container and every other chunk stay byte-for-byte unchanged.
static NSData *SamaeCallToneCAFZeroedPCM(NSData *data) {
    if (data.length < 8) return nil;
    const uint8_t *bytes = data.bytes;
    if (memcmp(bytes, "caff", 4) != 0) return nil;

    bool isPCM = false;
    NSUInteger offset = 8;
    while (offset + 12 <= data.length) {
        const uint8_t *type = bytes + offset;
        uint64_t rawSize = 0;
        for (int i = 0; i < 8; i++)
            rawSize = (rawSize << 8) | bytes[offset + 4 + i];
        if (rawSize > INT64_MAX) return nil;
        int64_t size = (int64_t)rawSize;
        if (size < 0) return nil;

        NSUInteger body = offset + 12;
        if (memcmp(type, "desc", 4) == 0) {
            // mSampleRate (8) then mFormatID
            if (body + 32 > data.length) return nil;
            isPCM = memcmp(bytes + body + 8, "lpcm", 4) == 0;
        } else if (memcmp(type, "data", 4) == 0) {
            if (!isPCM) return nil;
            NSUInteger start = body + 4; // skip mEditCount
            NSUInteger end;
            if (rawSize > (uint64_t)(data.length - body)) end = data.length;
            else end = body + (NSUInteger)rawSize;
            if (start > end) return nil;
            NSMutableData *copy = [data mutableCopy];
            memset((uint8_t *)copy.mutableBytes + start, 0, end - start);
            return copy;
        }

        if (rawSize > (uint64_t)(data.length - body)) return nil;
        offset = body + (NSUInteger)rawSize;
    }
    return nil;
}

// Loudest sample in a file, decoded to float.
static bool SamaeCallToneAudioPeak(NSData *data, NSString *fileExtension,
                                   float *outPeak, NSError **errorOut) {
    if (data.length == 0) return false;
    NSString *path = SamaeCallToneTempPath(fileExtension);
    if (![data writeToFile:path options:NSDataWritingAtomic error:errorOut]) {
        SamaeCallToneRemoveTemp(path);
        return false;
    }
    @try {
        NSError *error = nil;
        AVAudioFile *file = [[AVAudioFile alloc]
            initForReading:[NSURL fileURLWithPath:path] error:&error];
        if (!file) {
            if (errorOut) *errorOut = error;
            return false;
        }
        AVAudioPCMBuffer *buffer = [[AVAudioPCMBuffer alloc]
            initWithPCMFormat:file.processingFormat frameCapacity:4096];
        if (!buffer || !buffer.floatChannelData) {
            if (errorOut) {
                *errorOut = SamaeCallToneError(1,
                    @"Could not allocate an audio buffer.");
            }
            return false;
        }
        float peak = 0.0f;
        while (file.framePosition < file.length) {
            NSError *readError = nil;
            if (![file readIntoBuffer:buffer error:&readError]) {
                if (errorOut) *errorOut = readError;
                return false;
            }
            if (buffer.frameLength == 0) break;
            float * const *channels = buffer.floatChannelData;
            if (!channels) break;
            AVAudioChannelCount channelCount = buffer.format.channelCount;
            for (AVAudioChannelCount channel = 0; channel < channelCount; channel++) {
                const float *samples = channels[channel];
                for (AVAudioFrameCount index = 0; index < buffer.frameLength; index++) {
                    float value = fabsf(samples[index]);
                    if (value > peak) peak = value;
                }
            }
        }
        if (outPeak) *outPeak = peak;
        return true;
    } @finally {
        SamaeCallToneRemoveTemp(path);
    }
}

BOOL SamaeCallToneDataIsSilent(NSData *data, NSString *fileExtension) {
    float peak = 0.0f;
    NSError *error = nil;
    if (!SamaeCallToneAudioPeak(data, fileExtension, &peak, &error)) {
        NSLog(@"[CALLREC] Could not decode %@ audio: %@",
              fileExtension, error.localizedDescription ?: @"unknown");
        return NO;
    }
    return peak <= kSamaeCallToneSilentPeak;
}

static NSData *SamaeCallToneRenderSilence(AVAudioFramePosition frames,
                                           NSDictionary *settings,
                                           NSString *fileExtension,
                                           NSError **errorOut) {
    NSString *path = SamaeCallToneTempPath(fileExtension);
    @try {
        NSError *error = nil;
        AVAudioFile *output = [[AVAudioFile alloc]
            initForWriting:[NSURL fileURLWithPath:path]
                  settings:settings
              commonFormat:AVAudioPCMFormatFloat32
                 interleaved:NO
                       error:&error];
        if (!output) {
            if (errorOut) *errorOut = error;
            return nil;
        }
        AVAudioFrameCount chunk = 4096;
        AVAudioPCMBuffer *buffer = [[AVAudioPCMBuffer alloc]
            initWithPCMFormat:output.processingFormat frameCapacity:chunk];
        if (!buffer || !buffer.floatChannelData) {
            if (errorOut) {
                *errorOut = SamaeCallToneError(3,
                    @"Could not allocate a silence buffer.");
            }
            return nil;
        }

        AVAudioFramePosition remaining = frames;
        while (remaining > 0) {
            AVAudioFrameCount count = (AVAudioFrameCount)
                MIN((AVAudioFramePosition)chunk, remaining);
            buffer.frameLength = count;
            for (AVAudioChannelCount channel = 0;
                 channel < output.processingFormat.channelCount; channel++)
                memset(buffer.floatChannelData[channel], 0, count * sizeof(float));
            if (![output writeFromBuffer:buffer error:&error]) {
                if (errorOut) *errorOut = error;
                return nil;
            }
            remaining -= count;
        }
        // Releasing the file finalises the container before it is read back.
        output = nil;
        NSData *data = [NSData dataWithContentsOfFile:path];
        if (data.length == 0) {
            if (errorOut) {
                *errorOut = SamaeCallToneError(4,
                    @"The silence file was empty.");
            }
            return nil;
        }
        return data;
    } @finally {
        SamaeCallToneRemoveTemp(path);
    }
}

NSData *SamaeCallToneSilenceMatching(NSData *original, NSString *fileExtension,
                                     NSError **errorOut) {
    if (original.length == 0) return nil;
    if ([fileExtension caseInsensitiveCompare:@"caf"] == NSOrderedSame) {
        NSData *zeroed = SamaeCallToneCAFZeroedPCM(original);
        if (zeroed) return zeroed;
    }

    NSString *path = SamaeCallToneTempPath(fileExtension);
    AVAudioFramePosition frames = 0;
    AVAudioFormat *format = nil;
    NSDictionary *settings = nil;
    @try {
        if (![original writeToFile:path options:NSDataWritingAtomic error:errorOut]) return nil;
        NSError *error = nil;
        AVAudioFile *file = [[AVAudioFile alloc]
            initForReading:[NSURL fileURLWithPath:path] error:&error];
        if (!file) {
            if (errorOut) *errorOut = error;
            return nil;
        }
        frames = file.length;
        format = file.processingFormat;
        settings = file.fileFormat.settings;
    } @finally {
        SamaeCallToneRemoveTemp(path);
    }
    if (frames <= 0 || !format || settings.count == 0) {
        if (errorOut) {
            *errorOut = SamaeCallToneError(5,
                @"The tone has no audio frames.");
        }
        return nil;
    }

    NSError *renderError = nil;
    NSData *silence = SamaeCallToneRenderSilence(frames, settings, fileExtension, &renderError);
    if (!silence && [fileExtension caseInsensitiveCompare:@"caf"] == NSOrderedSame) {
        NSDictionary *pcm16 = @{
            AVFormatIDKey: @(kAudioFormatLinearPCM),
            AVSampleRateKey: @(format.sampleRate),
            AVNumberOfChannelsKey: @(format.channelCount),
            AVLinearPCMBitDepthKey: @16,
            AVLinearPCMIsFloatKey: @NO,
            AVLinearPCMIsBigEndianKey: @NO,
        };
        silence = SamaeCallToneRenderSilence(frames, pcm16, fileExtension, &renderError);
    }
    if (silence.length == 0) {
        if (errorOut) *errorOut = renderError;
        return nil;
    }
    return silence;
}
