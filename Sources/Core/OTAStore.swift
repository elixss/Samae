// SPDX-License-Identifier: GPL-3.0-only
//
//  OTAStore.swift
//  Blocks or restores iOS over-the-air software updates.
//
//  Two layers, applied together:
//    1) Preference plists (always available through Hotd0g):
//         /var/mobile/Library/Preferences/com.apple.softwareupdateservicesd.plist
//         /var/mobile/Library/Preferences/com.apple.MobileSoftwareUpdate.plist
//       The SUQueryCustomerBuilds key is set to NO when blocking and to YES
//       when restoring. iOS checks this before contacting the catalog. An
//       explicit YES (not a bare removal) is used to restore, because cfprefsd
//       caches the domain and re-flushes its old NO over a plain key removal,
//       which left the block impossible to reverse.
//    2) MobileGestalt internal flags (iOS 26.0 – 27.4 beta 1):
//         LBJfwOEzExRxzlAnSuI7eg, EqrsVvjcYDdxHBiQmGhAWw, Oji6HRoPi7rH7HPdWVakuw
//       These mark the device as "internal", which makes iOS query internal
//       Apple catalogs that don't ship signed OTAs — the strongest block
//       Samae can do without a kexploit.
//
//  Based on public-domain OTA disable logic.
//

import Foundation

enum OTAStore {
    static let suQueryCustomerBuilds = "SUQueryCustomerBuilds"
    static let otaPrefs: [PlistDomain] = [.softwareUpdateServices, .mobileSoftwareUpdate]
    static let mgInternalKeys: [String] = [
        MobileGestalt.intStorage,
        MobileGestalt.intInstall,
        MobileGestalt.internalSettings,
    ]

    /// True when BOTH preference plists currently have SUQueryCustomerBuilds=NO.
    static var isPrefsBlocked: Bool {
        otaPrefs.allSatisfy {
            (PlistStore.shared.value(forKey: suQueryCustomerBuilds, domain: $0) as? NSNumber)?.boolValue == false
        }
    }

    /// True when all three MobileGestalt internal flags are set in CacheExtra.
    static var isGestaltBlocked: Bool {
        let extra = MobileGestaltStore.cacheExtra()
        return mgInternalKeys.allSatisfy { (extra[$0] as? NSNumber)?.intValue == 1 }
    }

    /// Apply the OTA block. Writes the two prefs plists, and when
    /// `useGestalt` is true also sets the three MobileGestalt internal flags.
    /// Returns (prefsWritten, gestaltWritten). Throws on fatal IO failure.
    static func block(useGestalt: Bool, log: @escaping (String) -> Void) throws -> (Bool, Bool) {
        var prefsOK = true
        for domain in otaPrefs {
            do {
                let reverted = try PlistStore.shared.write(
                    domain, changes: [suQueryCustomerBuilds: NSNumber(value: false)], log: log)
                if reverted { prefsOK = false }
            } catch { prefsOK = false; log("prefs \(domain.rawValue): \(error)") }
        }
        var mgOK = false
        if useGestalt && MGCompat.isSupported {
            let set: [String: Any] = Dictionary(uniqueKeysWithValues: mgInternalKeys.map { ($0, NSNumber(value: 1)) })
            mgOK = try MobileGestaltStore.apply(set: set, remove: [], log: log)
        }
        return (prefsOK, mgOK)
    }

    /// Clear the OTA block. Sets SUQueryCustomerBuilds=YES in both prefs, and
    /// when `useGestalt` is true removes the three MobileGestalt internal flags.
    static func unblock(useGestalt: Bool, log: @escaping (String) -> Void) throws -> (Bool, Bool) {
        var prefsOK = true
        for domain in otaPrefs {
            do {
                // Write an explicit YES rather than removing the key: cfprefsd
                // re-flushes its cached NO over a bare removal within a second,
                // so a plain delete leaves the device still blocked.
                let reverted = try PlistStore.shared.write(
                    domain, changes: [suQueryCustomerBuilds: NSNumber(value: true)], log: log)
                if reverted { prefsOK = false }
            } catch { prefsOK = false; log("prefs \(domain.rawValue): \(error)") }
        }
        var mgOK = false
        if useGestalt && MGCompat.isSupported {
            mgOK = try MobileGestaltStore.apply(set: [:], remove: Set(mgInternalKeys), log: log)
        }
        return (prefsOK, mgOK)
    }

    // MARK: - Apple TV (tvOS seed) MobileAsset profile

    /// Redirects MobileAsset to a tvOS seed catalog (and sets the companion
    /// seed/audience keys) so iOS finds no applicable OTA. Mirrors the Apple TV
    /// beta configuration profile.
    static let tvSeedURL = "https://mesu.apple.com/assets/tvOS26DeveloperSeed"
    static let tvAssetAudience = "0fded8f8-415e-4dd2-8924-02fd0fcd4f74"

    static var tvProfileChanges: [PlistDomain: [String: Any]] {
        [
            .globalPreferences: ["SeedGroup": "PublicBeta"],
            .seeding: ["SeedProgram": "AppleSeed"],
            .feedbackAssistant: ["SBIconVisibility": NSNumber(value: true)],
            .mobileAsset: [
                "MobileAssetAssetAudience": tvAssetAudience,
                "MobileAssetSUAllowOSVersionChange": NSNumber(value: false),
                "MobileAssetSUAllowSameVersionFullReplacement": NSNumber(value: false),
                "MobileAssetServerURL-com.apple.MobileAsset.MobileSoftwareUpdate.UpdateBrain": tvSeedURL,
                "MobileAssetServerURL-com.apple.MobileAsset.RecoveryOSUpdate": tvSeedURL,
                "MobileAssetServerURL-com.apple.MobileAsset.RecoveryOSUpdateBrain": tvSeedURL,
                "MobileAssetServerURL-com.apple.MobileAsset.SoftwareUpdate": tvSeedURL,
            ],
        ]
    }

    /// True when the MobileAsset SoftwareUpdate server URL points at a tvOS seed.
    static var isTVProfileBlocked: Bool {
        let key = "MobileAssetServerURL-com.apple.MobileAsset.SoftwareUpdate"
        return (PlistStore.shared.value(forKey: key, domain: .mobileAsset) as? String)?
            .localizedCaseInsensitiveContains("tvos") == true
    }

    /// Applies (or removes) the Apple TV profile across its four domains.
    /// Returns true when every write stuck. Throws on fatal IO failure.
    @discardableResult
    static func applyTVProfile(_ enable: Bool, log: @escaping (String) -> Void) throws -> Bool {
        var ok = true
        for (domain, keys) in tvProfileChanges {
            var changes: [String: Any?] = [:]
            for (k, v) in keys {
                // updateValue keeps a nil value in the dict (subscript = nil would
                // drop the key, so unblock would send PlistStore nothing to clear).
                let val: Any? = enable ? v : nil
                changes.updateValue(val, forKey: k)
            }
            do {
                let reverted = try PlistStore.shared.write(domain, changes: changes, log: log)
                if reverted && enable { ok = false }
            } catch { ok = false; log("\(domain.rawValue): \(error)") }
        }
        return ok
    }
}
