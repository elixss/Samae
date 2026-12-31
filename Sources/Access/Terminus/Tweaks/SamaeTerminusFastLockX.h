//
//  fastlockx_lite.h
//  Samae
//

#ifndef SamaeTerminusFastLockX_h
#define SamaeTerminusFastLockX_h

#import <stdbool.h>

typedef struct {
    bool pulseBiometricRetry;
    bool attemptUnlock;
    bool blockOnMusic;
    bool blockOnFlashlight;
    bool blockOnLowPowerMode;
    bool diagnosticLogging;
    double retryIntervalSeconds;
} SamaeTerminusFastLockXConfig;

bool SamaeTerminusFastLockXProbeInSession(void);
bool SamaeTerminusFastLockXRunInSession(SamaeTerminusFastLockXConfig config);
bool SamaeTerminusFastLockXEnableAlwaysOnInSession(SamaeTerminusFastLockXConfig config);
bool SamaeTerminusFastLockXSetAlwaysOnActiveInSession(bool active);
bool SamaeTerminusFastLockXAttemptUnlockInSession(bool diagnosticLogging);
bool SamaeTerminusFastLockXDisableAlwaysOnInSession(void);
void SamaeTerminusFastLockXForgetRemoteState(void);

#endif /* SamaeTerminusFastLockX_h */
