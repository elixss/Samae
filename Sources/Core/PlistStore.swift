// SPDX-License-Identifier: GPL-3.0-only
//
//  PlistStore.swift
//  Direct preference edits with per-key snapshots. Never replace the entire
//  domain with a backup: other settings may have changed in the meantime.

import Foundation
import Darwin

enum PlistDomain: String, CaseIterable {
    case springboard = "com.apple.springboard"
    case globalPreferences = ".GlobalPreferences"
    case preferences = "com.apple.Preferences"
    case mobilePhone = "com.apple.mobilephone"
    case coreTelephony = "com.apple.coretelephony"
    case camera = "com.apple.camera"
    case sharingd = "com.apple.sharingd"
    case coreAnimation = "com.apple.coreanimation"
    case pasteboard = "com.apple.Pasteboard"
    case accessibility = "com.apple.Accessibility"
    case safari = "com.apple.mobilesafari"
    case coreMotion = "com.apple.CoreMotion"
    case appStore = "com.apple.AppStore"
    case backboardd = "com.apple.backboardd"
    case wifiUI = "com.apple.wifi.ui"
    case uiKit = "com.apple.UIKit"
    case softwareUpdateServices = "com.apple.softwareupdateservicesd"
    case softwareUpdateSettings = "com.apple.softwareupdatesettings"
    case softwareUpdateServicesUIiOS = "com.apple.softwareupdateservices.ui.ios"
    case mobileSoftwareUpdate = "com.apple.MobileSoftwareUpdate"
    case mobileAsset = "com.apple.MobileAsset"
    case seeding = "com.apple.seeding"
    case feedbackAssistant = "com.apple.appleseed.FeedbackAssistant"
    case demoSettings = "com.apple.demo-settings"
    // Diagnostic-profile managed-defaults domains (Experimental page).
    case mobileBluetoothDebug = "com.apple.MobileBluetooth.debug"
    case coreCaptureBT = "com.apple.corecapture.configure.bt"
    case apsd = "com.apple.apsd"
    case persistentConnection = "com.apple.persistentconnection"
    case assistantLogging = "com.apple.assistant.logging"
    case voiceTrigger = "com.apple.voicetrigger"
    case voiceServicesLogging = "com.apple.voiceserviceslogging"
    case commcenter = "com.apple.commcenter"
    case ccPerformanceTrace = "com.apple.control-center.PerformanceTraceModule"
    case coreAudioCAReporting = "com.apple.coreaudio.careporting"
    case tailspin = "com.apple.tailspin"
    case powerlogd = "com.apple.powerlogd"
    case locationd = "com.apple.locationd"
    case gpsd = "gpsd"
    case homed = "com.apple.homed"
    case tapToRadar = "com.apple.TapToRadar"
    case wifiApp = "com.apple.wifi.app"
    case chronod = "com.apple.chronod"
    case mobileSlideshow = "com.apple.mobileslideshow"
    case telephonyUtilities = "com.apple.TelephonyUtilities"
    case telephonyPreferences = "com.apple.TelephonyPreferences"
    case cameraCapture = "com.apple.cameracapture"
    case callHistory = "com.apple.CallHistory"
    case systemStatus = "com.apple.systemstatus"
    case systemStatusUI = "com.apple.SystemStatusUI"
    case videoConferenceModule = "com.apple.replaykit.VideoConferenceControlCenterModule"
    case audioConferenceModule = "com.apple.replaykit.AudioConferenceControlCenterModule"
    case pingMyWatchModule = "com.apple.PingMyWatchControlCenterUI"

    var fileName: String { rawValue + ".plist" }

    /// Darwin notifications that make the owning daemon reload this domain's
    /// preferences live, so the change applies without a reboot. Empty for
    /// domains whose client only re-reads on respring or relaunch.
    var darwinNotifications: [String] {
        switch self {
        case .sharingd:
            return ["com.apple.Sharing.prefsChanged"]
        case .softwareUpdateServices, .mobileSoftwareUpdate:
            return ["SUPreferencesChangedNotification", "SUPreferencesChangedNotificationAutoUpdate"]
        case .accessibility:
            return [
                "com.apple.accessibility.cache.ax",
                "com.apple.accessibility.cache.ast",
                "com.apple.accessibility.cache.back.tap.enabled",
            ]
        default:
            return []
        }
    }
}

enum PlistStoreError: LocalizedError {
    case io(String)
    var errorDescription: String? {
        switch self {
        case .io(let s): return L("Read/write failed: ") + s
        }
    }
}

final class PlistStore {
    static let shared = PlistStore()

    var accessMethod: String { Hotd0g.accessRouteDescription }
    private let recordKey = "Samae.prefs.written.v1"
    private let mutationLock = NSLock()

    // MARK: - Keys Samae has written (for restore)

    private func recordedKeys(_ domain: PlistDomain) -> [String] {
        let map = UserDefaults.standard.dictionary(forKey: recordKey) as? [String: [String]] ?? [:]
        return map[domain.rawValue] ?? []
    }

    private func snapshotURL(_ domain: PlistDomain) -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Samae/PreferenceBackups")
            .appendingPathComponent(domain.fileName)
    }

    /// An empty array records an originally absent key. A single element preserves
    /// its exact plist value, including an explicit false or an empty collection.
    private func originals(_ domain: PlistDomain) throws -> [String: [Any]] {
        let url = snapshotURL(domain)
        guard let data = try StoredFile.readIfPresent(url) else {
            return [:]
        }
        guard let values = try StoredFile.dictionary(data, at: url) as? [String: [Any]],
              !values.isEmpty, values.values.allSatisfy({ $0.count <= 1 }) else {
            throw CocoaError(.fileReadCorruptFile)
        }
        return values
    }

    private func snapshot(_ domain: PlistDomain, keys: [String], current: [String: Any]) throws {
        var saved = try originals(domain)
        let legacy = Set(recordedKeys(domain))
        for key in keys where saved[key] == nil && !legacy.contains(key) {
            saved[key] = current[key].map { [$0] } ?? []
        }
        guard !saved.isEmpty else {
            return
        }
        let url = snapshotURL(domain)
        let bytes = try PropertyListSerialization.data(fromPropertyList: saved, format: .binary, options: 0)
        try persistSnapshotBytes(bytes, at: url)
    }

    private func persistSnapshotBytes(_ bytes: Data?, at url: URL) throws {
        let parent = url.deletingLastPathComponent()
        if let bytes {
            try FileManager.default.createDirectory(at: parent, withIntermediateDirectories: true)
            try bytes.write(to: url, options: .atomic)
            guard try Data(contentsOf: url) == bytes else {
                throw PlistStoreError.io("preference backup failed readback")
            }
            let fd = open(url.path, O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
            guard fd >= 0 else { throw PlistStoreError.io("preference backup could not be opened") }
            defer { _ = close(fd) }
            guard fsync(fd) == 0 else {
                throw PlistStoreError.io("preference backup could not be synced")
            }
        } else {
            do { try FileManager.default.removeItem(at: url) }
            catch CocoaError.fileNoSuchFile { return }
            guard try StoredFile.readIfPresent(url) == nil else {
                throw PlistStoreError.io("preference backup removal failed readback")
            }
        }
        let dirFD = open(parent.path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        guard dirFD >= 0 else { throw PlistStoreError.io("preference backup directory could not be opened") }
        defer { _ = close(dirFD) }
        guard fsync(dirFD) == 0 else {
            throw PlistStoreError.io("preference backup directory could not be synced")
        }
    }

    private func clearRecorded(_ domain: PlistDomain, keys: Set<String>) {
        var map = UserDefaults.standard.dictionary(forKey: recordKey) as? [String: [String]] ?? [:]
        let remaining = (map[domain.rawValue] ?? []).filter { !keys.contains($0) }
        map[domain.rawValue] = remaining.isEmpty ? nil : remaining
        UserDefaults.standard.set(map, forKey: recordKey)
    }

    // MARK: - cfprefsd cache flush

    private typealias CFPreferencesFlushFn = @convention(c) (CFString, CFString) -> Void

    private static let cfPrefsFlushFn: CFPreferencesFlushFn? = {
        let rtldDefault = UnsafeMutableRawPointer(bitPattern: -2)
        guard let sym = dlsym(rtldDefault, "_CFPreferencesFlushCachesForIdentifier") else {
            return nil
        }
        return unsafeBitCast(sym, to: CFPreferencesFlushFn.self)
    }()

    /// Forces `cfprefsd` (`handleFlushSourceForDomainMessage:`, XPC op 4 — unguarded
    /// for all sandboxed clients) to synchronously flush any pending dirty changes to
    /// disk, clear its in-memory `_plist` cache and cached fd, and bump the domain's
    /// shared-memory generation counter so running processes reload from disk.
    func flushPreferencesDaemon(for domain: PlistDomain) {
        guard let flush = Self.cfPrefsFlushFn else { return }
        if domain == .globalPreferences {
            flush(kCFPreferencesAnyApplication, kCFPreferencesCurrentUser)
        } else {
            flush(domain.rawValue as CFString, kCFPreferencesCurrentUser)
        }
    }

    /// Flushes cfprefsd's cache for an arbitrary preference-domain identifier
    /// (an app bundle id, or com.apple.UIKit) — for stores that write their own
    /// domains directly rather than going through `write(_:changes:log:)`.
    func flushCaches(identifier: String) {
        guard let flush = Self.cfPrefsFlushFn else { return }
        flush(identifier as CFString, kCFPreferencesCurrentUser)
    }

    /// Posts the domain's Darwin reload notifications so the owning daemon
    /// re-reads the preference file immediately, avoiding a reboot.
    func postDarwinNotifications(for domain: PlistDomain) {
        let center = CFNotificationCenterGetDarwinNotifyCenter()
        for name in domain.darwinNotifications {
            CFNotificationCenterPostNotification(center, CFNotificationName(name as CFString), nil, nil, true)
        }
    }

    // MARK: - Direct system plist I/O via hotd0g

    /// Reads the real system preference file under `/private/var/mobile/Library/Preferences/`.
    /// We must NOT use `CFPreferencesCopyAppValue` / `CFPreferencesSetAppValue` for
    /// `com.apple.springboard`, because iOS redirects sandboxed app-domain calls to
    /// the app's own container plist where SpringBoard never reads them.
    func value(forKey key: String, domain: PlistDomain) -> Any? {
        readDiskDictionary(domain)?[key]
    }

    /// Reads the entire preference dictionary once (avoids repeated hotd0g grants during load).
    func dictionary(for domain: PlistDomain) -> [String: Any] {
        readDiskDictionary(domain) ?? [:]
    }

    func allKeys(_ domain: PlistDomain) -> [String] {
        Array(dictionary(for: domain).keys).sorted()
    }

    private func readDiskDictionary(_ domain: PlistDomain) -> [String: Any]? {
        guard (try? Hotd0g.grant("/private/var/mobile/Library")) != nil else { return nil }
        // Flush cfprefsd before reading so any pending dirty keys in memory are
        // committed to disk first and cfprefsd drops its cached _plist / fd.
        flushPreferencesDaemon(for: domain)
        let path = "/private/var/mobile/Library/Preferences/" + domain.fileName
        guard let data = FileManager.default.contents(atPath: path),
              let obj = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil),
              let parsed = obj as? [String: Any] else { return nil }
        return parsed
    }

    func hasBackup(_ domain: PlistDomain, keys: Set<String>? = nil) -> Bool {
        if let keys {
            let originals = (try? originals(domain)) ?? [:]
            return !keys.isDisjoint(with: originals.keys) || !keys.isDisjoint(with: recordedKeys(domain))
        }
        return !recordedKeys(domain).isEmpty || FileManager.default.fileExists(atPath: snapshotURL(domain).path)
    }

    // MARK: - Write

    /// Writes the domain plist once. The Bool return is retained for existing callers.
    @discardableResult
    func write(_ domain: PlistDomain, changes: [String: Any?], log: (String) -> Void) throws -> Bool {
        guard !changes.isEmpty else { return false }
        mutationLock.lock()
        defer { mutationLock.unlock() }
        for (key, value) in changes {
            SamaeLog.shared.append("[prefs] set \(key) = \(value.map { "\($0)" } ?? "<remove>") in \(domain.fileName)")
        }
        // Flush cfprefsd before writing so it commits any pending dirty keys and
        // drops its cached copy (otherwise it can clobber our on-disk edit), then
        // flush again after so it reloads our new values from disk and bumps the
        // domain's shared-memory generation counter for running processes.
        flushPreferencesDaemon(for: domain)
        defer {
            flushPreferencesDaemon(for: domain)
            postDarwinNotifications(for: domain)
        }
        try writeFileFallback(domain, changes: changes, captureOriginals: true, log: log)
        return false
    }

    /// Writes the plist file directly after granting `/private/var/mobile/Library`.
    private func writeFileFallback(_ domain: PlistDomain, changes: [String: Any?],
                                   captureOriginals: Bool, log: (String) -> Void) throws {
        do {
            try Hotd0g.grant("/private/var/mobile/Library")
        } catch {
            throw PlistStoreError.io("Library grant failed: \(error.localizedDescription)")
        }
        let directory = URL(fileURLWithPath: "/private/var/mobile/Library/Preferences",
                            isDirectory: true)
        let url = directory.appendingPathComponent(domain.fileName)
        let backupURL = snapshotURL(domain)
        let priorSnapshot = captureOriginals ? try StoredFile.readIfPresent(backupURL) : nil
        var snapshotAttempted = false
        var committed = false
        do {
            try PreferenceFileTransaction.replace(in: directory, fileName: domain.fileName,
                                                  onCommit: { committed = true }) { existing in
                var dict = try existing.map { try StoredFile.dictionary($0, at: url) } ?? [:]
                if captureOriginals {
                    snapshotAttempted = true
                    try snapshot(domain, keys: Array(changes.keys), current: dict)
                }
                for (key, value) in changes {
                    if let value { dict[key] = value }
                    else { dict.removeValue(forKey: key) }
                }
                guard let data = try? PropertyListSerialization.data(
                    fromPropertyList: dict, format: .binary, options: 0) else {
                    throw PlistStoreError.io("could not encode \(domain.fileName)")
                }
                return data
            }
        } catch let writeError {
            if snapshotAttempted && !committed {
                do { try persistSnapshotBytes(priorSnapshot, at: backupURL) }
                catch let backupError {
                    throw PlistStoreError.io("\(domain.fileName): \(writeError.localizedDescription); backup rollback failed: \(backupError.localizedDescription)")
                }
            }
            throw PlistStoreError.io("\(domain.fileName): \(writeError.localizedDescription)")
        }
        SamaeLog.shared.append("[prefs] wrote \(changes.count) key(s) directly to \(domain.fileName) — reboot required")
        log("wrote \(changes.count) key(s) directly to \(domain.fileName) (reboot required)")
    }

    // MARK: - Restore

    /// Legacy installations recorded key names only. Preserve their removal
    /// behavior and restore exact pre-edit values for newly tracked keys.
    @discardableResult
    func restore(_ domain: PlistDomain, keys: Set<String>? = nil, log: (String) -> Void) throws -> Bool {
        mutationLock.lock()
        defer { mutationLock.unlock() }
        let saved = try originals(domain)
        var changes: [String: Any?] = [:]
        for key in recordedKeys(domain) where keys?.contains(key) ?? true {
            changes.updateValue(nil, forKey: key)
        }
        for (key, values) in saved where keys?.contains(key) ?? true {
            changes.updateValue(values.first, forKey: key)
        }
        guard !changes.isEmpty else {
            return false
        }
        // Same cfprefsd dance as write(): drop the cache before writing so it
        // can't clobber our edit, flush after so it reloads the restored values,
        // then notify the owning daemon so the restore is live without a reboot.
        flushPreferencesDaemon(for: domain)
        var reloaded = false
        defer {
            if !reloaded {
                flushPreferencesDaemon(for: domain)
                postDarwinNotifications(for: domain)
            }
        }
        try writeFileFallback(domain, changes: changes, captureOriginals: false, log: log)
        flushPreferencesDaemon(for: domain)
        postDarwinNotifications(for: domain)
        reloaded = true
        if !saved.isEmpty {
            let url = snapshotURL(domain)
            let remaining = saved.filter { !changes.keys.contains($0.key) }
            if remaining.isEmpty {
                try FileManager.default.removeItem(at: url)
            } else if remaining.count != saved.count {
                let data = try PropertyListSerialization.data(fromPropertyList: remaining, format: .binary, options: 0)
                try data.write(to: url, options: .atomic)
            }
        }
        clearRecorded(domain, keys: Set(changes.keys))
        return true
    }

    // MARK: - Diagnostics

    func diagnostics() -> String {
        var lines: [String] = ["access: \(accessMethod)"]
        for domain in PlistDomain.allCases {
            let saved = (try? originals(domain)) ?? [:]
            let recorded = Set(recordedKeys(domain)).union(saved.keys).sorted()
            lines.append("\(domain.rawValue): written=\(recorded.count)")
            var sample: [String] = []
            for key in recorded.prefix(6) {
                if let v = value(forKey: key, domain: domain) { sample.append("\(key)=\(v)") }
            }
            if !sample.isEmpty { lines.append("   " + sample.joined(separator: ", ")) }
        }
        return lines.joined(separator: "\n")
    }
}
