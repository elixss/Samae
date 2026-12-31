// SPDX-License-Identifier: AGPL-3.0-only
//
//  SamaeTerminusAppDecrypt.h
//  Samae
//
//  App Decrypt, adapted from the App Decrypt implementation in
//  https://github.com/kolbicz/Cyanide-terminus (AGPL-3.0-only). The original
//  idea is from lara by rooootdev; the mremap approach is as used by
//  flexdecrypt. Samae keeps the process-backed FairPlay pager path used on
//  iOS 18 and later.
//
//  The output is an unsigned IPA of the main app plus the frameworks loaded
//  in its process. App extensions and Watch apps that aren't loaded are left
//  out with a warning. Samae never signs or installs the result.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// The steps the user sees while a decrypt runs. The fraction counts from
/// Decrypt onward; the closing session phase is reported after the IPA is on
/// disk.
typedef NS_ENUM(NSInteger, SamaeTerminusAppDecryptPhase) {
    SamaeTerminusAppDecryptPhasePrepare = 0,
    SamaeTerminusAppDecryptPhaseStartApp,
    SamaeTerminusAppDecryptPhaseDecrypt,
    SamaeTerminusAppDecryptPhasePack,
    SamaeTerminusAppDecryptPhaseDisconnect,
};

typedef void (^SamaeTerminusAppDecryptProgress)(SamaeTerminusAppDecryptPhase phase,
                                                NSString *detail,
                                                double fraction);

/// YES when this device/build can hold the Terminus SpringBoard session that
/// App Decrypt needs. `error` receives a user-readable reason when it can't.
FOUNDATION_EXPORT BOOL SamaeTerminusAppDecryptAvailable(
    NSString * _Nullable * _Nullable error);

/// Installed App Store apps on this device. Each dictionary contains `name`,
/// `bundleID`, `version` and `path` (the .app directory). Sideloaded apps and
/// apps without a FairPlay SC_Info directory are excluded.
FOUNDATION_EXPORT NSArray<NSDictionary *> *SamaeTerminusAppDecryptStoreApps(
    NSString * _Nullable * _Nullable error);

/// Documents/Decrypted, created on demand. This is the final IPA library.
FOUNDATION_EXPORT NSString *SamaeTerminusAppDecryptOutputDirectory(void);

/// Runs the decrypt inside an already-open SpringBoard session. `progress` is
/// called on the calling thread. Returns the IPA path, or nil with `errorOut`.
/// `warningOut` reports extensions/Watch apps that were left out. Blocking;
/// call off-main and use SamaeTerminusDecryptApp unless you own the session.
FOUNDATION_EXPORT NSString * _Nullable SamaeTerminusAppDecryptMakeIPA(
    NSDictionary *app,
    NSString * _Nullable customBundleID,
    SamaeTerminusAppDecryptProgress _Nullable progress,
    NSString * _Nullable * _Nullable warningOut,
    NSString * _Nullable * _Nullable errorOut);

/// Opens and holds the Terminus SpringBoard session (and its main-run-loop
/// pump on Duo), runs the decrypt, then closes the session in every exit path.
/// Blocking; call off-main. `customBundleID` is not exposed by the v1 Samae UI;
/// pass nil.
FOUNDATION_EXPORT NSString * _Nullable SamaeTerminusDecryptApp(
    NSDictionary *app,
    SamaeTerminusAppDecryptProgress _Nullable progress,
    NSString * _Nullable * _Nullable warningOut,
    NSString * _Nullable * _Nullable errorOut);

NS_ASSUME_NONNULL_END
