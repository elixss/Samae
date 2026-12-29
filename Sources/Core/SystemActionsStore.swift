// SPDX-License-Identifier: GPL-3.0-only
//
//  SystemActionsStore.swift
//  One-shot system preference actions: neutralize ScreenTimeAgent, and write
//  the NanoRegistry pairing keys for watchOS compatibility. Both back up the
//  original file first so the change can be reverted.
//

import Foundation
import Darwin

enum SystemActionsError: LocalizedError {
    case io(String)
    case verifyFailed
    var errorDescription: String? {
        switch self {
        case .io(let s): return L("Read/write failed: ") + s
        case .verifyFailed: return L("The file could not be verified after writing.")
        }
    }
}

enum SystemActionsStore {
    private static let fm = FileManager.default
    private static let libraryRoot = "/private/var/mobile/Library"

    /// Both Screen Time agent preference files. iOS installations have been
    /// observed to use either (or both) depending on the build.
    static let screenTimePaths = [
        "/private/var/mobile/Library/Preferences/ScreenTimeAgent.plist",
        "/private/var/mobile/Library/Preferences/com.apple.ScreenTimeAgent.plist",
    ]
    static func screenTimeBakPath(for path: String) -> String { path + ".bak" }
    /// Primary path (first one) kept for callers that expect a single path.
    static let screenTimePath = "/private/var/mobile/Library/Preferences/ScreenTimeAgent.plist"
    static let nanoPath = "/private/var/mobile/Library/Preferences/com.apple.NanoRegistry.plist"

    /// NanoRegistry pairing keys that restore watchOS pairing compatibility.
    static let nanoKeys: [String: Any] = [
        "IOS_PAIRING_EOL_MIN_PAIRING_COMPATIBILITY_VERSION_CHIPIDS": "",
        "maxPairingCompatibilityVersion": 37,
        "lastRestoreIdentifier": "CD97EEB8-BCD2-486B-BC13-C384E6B916C4",
        "minPairingCompatibilityVersionWithChipID": 1,
        "lastRestoreIdentifier_state": 0,
        "AdvertisingIdentifierSeed": "85E70251-1960-4DA0-A321-B68AC118FAB5",
        "minPairingCompatibilityVersion": 1,
    ]

    // MARK: - Backup store (app Documents)

    private static var backupDir: URL {
        fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Samae/SystemActionsBackup", isDirectory: true)
    }
    private static func backupURL(_ name: String) -> URL { backupDir.appendingPathComponent(name) }
    private static func absentMarkerURL(_ name: String) -> URL {
        backupDir.appendingPathComponent(name + ".was-absent")
    }
    private static func writtenURL(_ name: String) -> URL {
        backupDir.appendingPathComponent(name + ".written-by-samae")
    }
    private static func metadataURL(_ name: String) -> URL {
        backupDir.appendingPathComponent(name + ".original-metadata")
    }

    private static func originalMetadata(_ name: String) throws -> [String: NSNumber]? {
        guard let data = try fileDataIfPresent(metadataURL(name).path) else { return nil }
        guard let value = try? PropertyListSerialization.propertyList(
                  from: data, options: [], format: nil),
              let record = value as? [String: NSNumber],
              Set(record.keys) == Set(["uid", "gid", "mode", "flags"]) else {
            throw SystemActionsError.io("original metadata receipt for \(name) is invalid")
        }
        return record
    }

    private static func metadataMatches(_ info: stat, _ record: [String: NSNumber]) -> Bool {
        record["uid"]?.int64Value == Int64(info.st_uid) &&
        record["gid"]?.int64Value == Int64(info.st_gid) &&
        record["mode"]?.int64Value == Int64(info.st_mode & 0o7777) &&
        record["flags"]?.int64Value == Int64(info.st_flags)
    }

    private static func ensureOriginalMetadata(path: String, name: String,
                                               backup: Data) throws {
        guard let info = try fileInfoIfPresent(path),
              let current = try fileDataIfPresent(path) else {
            throw SystemActionsError.io("\(name) disappeared before metadata backup")
        }
        if let record = try originalMetadata(name) {
            guard metadataMatches(info, record) else {
                throw SystemActionsError.io("\(name) owner, mode or flags changed")
            }
            return
        }
        guard current == backup else {
            throw SystemActionsError.io("legacy backup for \(name) has no original metadata receipt")
        }
        let record: [String: NSNumber] = [
            "uid": NSNumber(value: info.st_uid),
            "gid": NSNumber(value: info.st_gid),
            "mode": NSNumber(value: info.st_mode & 0o7777),
            "flags": NSNumber(value: info.st_flags),
        ]
        let bytes = try PropertyListSerialization.data(
            fromPropertyList: record, format: .binary, options: 0)
        let url = metadataURL(name)
        try bytes.write(to: url, options: .atomic)
        guard try fileDataIfPresent(url.path) == bytes else { throw SystemActionsError.verifyFailed }
    }
    private static let absentPending = Data("SamaeAbsentPendingV1\n".utf8)
    private static let absentCreatedPrefix = Data("SamaeAbsentCreatedV1\n".utf8)
    private static let absentPlannedPrefix = Data("SamaeAbsentPlannedV2\n".utf8)
    private static let writtenPrefix = Data("SamaeWrittenV2\n".utf8)

    private static func plannedValues(_ record: Data, prefix: Data) throws -> [Data] {
        guard record.starts(with: prefix),
              let value = try? PropertyListSerialization.propertyList(
                  from: Data(record.dropFirst(prefix.count)), options: [], format: nil),
              let pair = value as? [Data], pair.count == 2, !pair[1].isEmpty else {
            throw SystemActionsError.io("write receipt is invalid")
        }
        return pair
    }

    private static func absentExpectedValues(_ marker: Data) throws -> [Data] {
        if marker == absentPending { return [] }
        if marker.starts(with: absentPlannedPrefix) {
            return try plannedValues(marker, prefix: absentPlannedPrefix).filter { !$0.isEmpty }
        }
        if marker.starts(with: absentCreatedPrefix) {
            let created = Data(marker.dropFirst(absentCreatedPrefix.count))
            guard !created.isEmpty else { throw SystemActionsError.io("empty absent receipt is ambiguous") }
            return [created]
        }
        throw SystemActionsError.io("legacy absent marker is ambiguous")
    }

    private static func writtenExpectedValues(_ record: Data) throws -> [Data] {
        if record.starts(with: writtenPrefix) {
            return try plannedValues(record, prefix: writtenPrefix)
        }
        return [record] // Earlier single-value receipt.
    }

    /// ENOENT is the only evidence that a file was absent. In particular,
    /// data protection and sandbox failures must never become absent markers.
    private static func fileInfoIfPresent(_ path: String) throws -> stat? {
        var info = stat()
        if path.withCString({ lstat($0, &info) }) != 0 {
            if errno == ENOENT { return nil }
            throw SystemActionsError.io("inspect \(path): \(String(cString: strerror(errno)))")
        }
        guard info.st_mode & mode_t(S_IFMT) == mode_t(S_IFREG) else {
            throw SystemActionsError.io("\(path) is not a regular file")
        }
        return info
    }

    private static func fileDataIfPresent(_ path: String) throws -> Data? {
        guard try fileInfoIfPresent(path) != nil else { return nil }
        do { return try Data(contentsOf: URL(fileURLWithPath: path)) }
        catch { throw SystemActionsError.io("read \(path): \(error.localizedDescription)") }
    }

    private static func validateBackupPlist(_ data: Data, name: String) throws {
        guard !data.isEmpty,
              (try? PropertyListSerialization.propertyList(from: data, options: [], format: nil)) is [String: Any] else {
            throw SystemActionsError.io("backup for \(name) is not a plist dictionary")
        }
    }

    private static func markerData(_ name: String) throws -> Data? {
        try fileDataIfPresent(absentMarkerURL(name).path)
    }
    private static func writtenData(_ name: String) throws -> Data? {
        try fileDataIfPresent(writtenURL(name).path)
    }

    static func hasBackup(_ name: String) -> Bool {
        fm.fileExists(atPath: backupURL(name).path) || fm.fileExists(atPath: absentMarkerURL(name).path)
    }

    /// True when either Screen Time plist has been neutralized (Documents backup
    /// exists for it, or a .bak sits beside the original).
    static func hasAnyScreenTimeBackup() -> Bool {
        for path in screenTimePaths {
            let name = (path as NSString).lastPathComponent
            if hasBackup(name) { return true }
            if fm.fileExists(atPath: screenTimeBakPath(for: path)) { return true }
        }
        return false
    }

    /// Saves the current file (or a verified-ENOENT marker) before the first edit.
    private static func backupOnce(path: String, name: String) throws {
        try Hotd0g.grant(libraryRoot)
        let saved = backupURL(name)
        let priorBackup = try fileDataIfPresent(saved.path)
        let marker = try markerData(name)
        let written = try writtenData(name)
        guard !(priorBackup != nil && marker != nil),
              !(marker != nil && written != nil),
              !(written != nil && priorBackup == nil) else {
            throw SystemActionsError.io("conflicting backups for \(name)")
        }
        if let priorBackup {
            try validateBackupPlist(priorBackup, name: name)
            try ensureOriginalMetadata(path: path, name: name, backup: priorBackup)
            let current = try fileDataIfPresent(path)
            let expected = try written.map(writtenExpectedValues) ?? []
            guard current == priorBackup || (current != nil && expected.contains(current!)) else {
                throw SystemActionsError.io("\(name) differs from its backup and last Samae write")
            }
            return
        }
        if let marker {
            guard try originalMetadata(name) == nil else {
                throw SystemActionsError.io("conflicting original metadata for absent \(name)")
            }
            let current = try fileDataIfPresent(path)
            let expected = try absentExpectedValues(marker)
            guard current == nil || expected.contains(current!) else {
                throw SystemActionsError.io("\(name) differs from Samae's pending write")
            }
            return
        }
        try fm.createDirectory(at: backupDir, withIntermediateDirectories: true)
        if let data = try fileDataIfPresent(path) {
            try validateBackupPlist(data, name: name)
            try data.write(to: saved, options: .atomic)
            guard try fileDataIfPresent(saved.path) == data else { throw SystemActionsError.verifyFailed }
            try ensureOriginalMetadata(path: path, name: name, backup: data)
        } else {
            guard try originalMetadata(name) == nil else {
                throw SystemActionsError.io("conflicting original metadata for absent \(name)")
            }
            let url = absentMarkerURL(name)
            try absentPending.write(to: url, options: .atomic)
            guard try markerData(name) == absentPending else { throw SystemActionsError.verifyFailed }
        }
    }

    /// Record the exact bytes Samae is about to create. Restore may delete
    /// the file only while its bytes still match this record.
    private static func recordCreatedFileIfNeeded(_ data: Data, before: Data?, name: String) throws {
        guard let marker = try markerData(name) else { return }
        _ = try absentExpectedValues(marker)
        let payload = try PropertyListSerialization.data(
            fromPropertyList: [before ?? Data(), data], format: .binary, options: 0)
        let record = absentPlannedPrefix + payload
        let url = absentMarkerURL(name)
        try record.write(to: url, options: .atomic)
        guard try markerData(name) == record else { throw SystemActionsError.verifyFailed }
    }

    private static func recordWrittenFileIfNeeded(_ data: Data, before: Data?, name: String) throws {
        guard try fileDataIfPresent(backupURL(name).path) != nil else { return }
        guard let before else { throw SystemActionsError.io("existing \(name) disappeared before write") }
        let payload = try PropertyListSerialization.data(
            fromPropertyList: [before, data], format: .binary, options: 0)
        let record = writtenPrefix + payload
        let url = writtenURL(name)
        try record.write(to: url, options: .atomic)
        guard try writtenData(name) == record else { throw SystemActionsError.verifyFailed }
    }

    // MARK: - Write helpers

    private static func writePlist(_ dict: [String: Any], to path: String) throws {
        try Hotd0g.grant(libraryRoot)
        guard let data = try? PropertyListSerialization.data(fromPropertyList: dict, format: .binary, options: 0) else {
            throw SystemActionsError.io("encode plist")
        }
        let before = try fileDataIfPresent(path)
        let name = (path as NSString).lastPathComponent
        // The backup holds old bytes and this receipt holds intended bytes.
        // The live file tells retry/restore whether rename committed.
        try recordCreatedFileIfNeeded(data, before: before, name: name)
        try recordWrittenFileIfNeeded(data, before: before, name: name)
        let url = URL(fileURLWithPath: path)
        let metadata = try originalMetadata(name)
        guard before == nil || metadata != nil else {
            throw SystemActionsError.io("original metadata for \(name) is missing")
        }
        // The shared transaction refuses root-owned targets and preserves
        // owner, group, mode and flags of an existing mobile-owned plist.
        do {
            try PreferenceFileTransaction.replace(
                in: url.deletingLastPathComponent(),
                fileName: url.lastPathComponent,
                checkpoint: { point in
                    if case .beforeRename = point, let metadata {
                        guard let info = try fileInfoIfPresent(path),
                              metadataMatches(info, metadata) else {
                            throw SystemActionsError.io("\(name) metadata changed before replacement")
                        }
                    }
                }) { current in
                guard current == before else {
                    throw SystemActionsError.io("\(path) changed before replacement")
                }
                return data
            }
        } catch { throw SystemActionsError.io(error.localizedDescription) }
        guard try fileDataIfPresent(path) == data else {
            throw SystemActionsError.verifyFailed
        }
        if let metadata {
            guard let info = try fileInfoIfPresent(path),
                  metadataMatches(info, metadata) else { throw SystemActionsError.verifyFailed }
        }
    }

    private static func readPlist(_ path: String) throws -> [String: Any] {
        try Hotd0g.grant(libraryRoot)
        guard let data = try fileDataIfPresent(path) else { return [:] }
        guard !data.isEmpty,
              let obj = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil),
              let dict = obj as? [String: Any] else {
            throw SystemActionsError.io("invalid plist at \(path)")
        }
        return dict
    }

    // MARK: - Actions

    /// Moves both ScreenTimeAgent.plist files aside to .bak so ScreenTimeAgent
    /// fails to load its preferences on next boot and stays inactive. Also
    /// keeps an app-Documents safety copy for each file. Idempotent when a
    /// .bak already exists. Reports an error if neither file nor .bak exists.
    static func neutralizeScreenTime() throws {
        try Hotd0g.grant(libraryRoot)
        var anyMoved = false
        var anyPresent = false
        var lastError: Error?
        for path in screenTimePaths {
            let name = (path as NSString).lastPathComponent
            let srcURL = URL(fileURLWithPath: path)
            let bakURL = URL(fileURLWithPath: screenTimeBakPath(for: path))
            let data: Data?
            do { data = try fileDataIfPresent(path) }
            catch { anyPresent = true; lastError = error; continue }
            guard let data else {
                // Already moved (bak exists) or never existed. Treat as success
                // for this file so we don't block the whole operation.
                do { if try fileInfoIfPresent(bakURL.path) != nil { anyMoved = true } }
                catch { lastError = error }
                continue
            }
            anyPresent = true
            let originalInfo: stat
            do {
                guard let info = try fileInfoIfPresent(path), info.st_uid == getuid(),
                      info.st_nlink == 1 else {
                    throw SystemActionsError.io("\(name) is not a single-link mobile-owned file")
                }
                originalInfo = info
            } catch { lastError = error; continue }
            do { try backupOnce(path: path, name: name) }
            catch { lastError = error; continue }
            let existingBak: stat?
            do { existingBak = try fileInfoIfPresent(bakURL.path) }
            catch { lastError = error; continue }
            if existingBak != nil {
                lastError = SystemActionsError.io("existing .bak for \(name) needs review")
                continue
            }
            do {
                let current = try fileInfoIfPresent(path)
                guard current?.st_dev == originalInfo.st_dev,
                      current?.st_ino == originalInfo.st_ino,
                      current?.st_uid == originalInfo.st_uid,
                      current?.st_gid == originalInfo.st_gid,
                      current?.st_mode == originalInfo.st_mode,
                      current?.st_flags == originalInfo.st_flags,
                      try fileDataIfPresent(path) == data else {
                    throw SystemActionsError.io("\(name) changed before .bak move")
                }
            } catch { lastError = error; continue }
            do { try fm.moveItem(at: srcURL, to: bakURL) }
            catch { lastError = SystemActionsError.io("move to .bak: \(error.localizedDescription)"); continue }
            do {
                let movedInfo = try fileInfoIfPresent(bakURL.path)
                guard movedInfo?.st_dev == originalInfo.st_dev,
                      movedInfo?.st_ino == originalInfo.st_ino,
                      movedInfo?.st_uid == originalInfo.st_uid,
                      movedInfo?.st_gid == originalInfo.st_gid,
                      movedInfo?.st_mode == originalInfo.st_mode,
                      movedInfo?.st_flags == originalInfo.st_flags,
                      try fileDataIfPresent(bakURL.path) == data,
                      try fileInfoIfPresent(path) == nil else {
                    throw SystemActionsError.verifyFailed
                }
                anyMoved = true
            } catch {
                // A writer may have changed the inode after our final read.
                // Put the same inode back at its original path if still safe.
                let verificationError = error
                do {
                    let moved = try fileInfoIfPresent(bakURL.path)
                    guard moved?.st_dev == originalInfo.st_dev,
                          moved?.st_ino == originalInfo.st_ino,
                          try fileInfoIfPresent(path) == nil else {
                        throw SystemActionsError.verifyFailed
                    }
                    try fm.moveItem(at: bakURL, to: srcURL)
                    let restored = try fileInfoIfPresent(path)
                    guard restored?.st_dev == originalInfo.st_dev,
                          restored?.st_ino == originalInfo.st_ino,
                          try fileInfoIfPresent(bakURL.path) == nil else {
                        throw SystemActionsError.verifyFailed
                    }
                    lastError = SystemActionsError.io(
                        "\(name) changed during .bak move; original path restored, inspect its contents (\(verificationError.localizedDescription))")
                } catch {
                    lastError = SystemActionsError.io(
                        "PARTIAL APPLY for \(name): original path may be absent; inspect \(bakURL.path) and Samae's Documents backup (\(error.localizedDescription))")
                }
            }
        }
        if let e = lastError { throw e }
        if anyMoved { return }
        if !anyPresent { throw SystemActionsError.io("no Screen Time Agent plist or .bak was found") }
        throw SystemActionsError.verifyFailed
    }

    /// Creates or updates com.apple.NanoRegistry.plist with the pairing keys
    /// (merged into any existing content; the file is created when absent).
    static func enableWatchCompatibility() throws {
        try backupOnce(path: nanoPath, name: "com.apple.NanoRegistry.plist")
        var dict = try readPlist(nanoPath)
        for (k, v) in nanoKeys { dict[k] = v }
        try writePlist(dict, to: nanoPath)
    }

    // MARK: - Restore

    private static func restore(path: String, name: String) throws {
        try Hotd0g.grant(libraryRoot)
        let url = URL(fileURLWithPath: path)
        let marker = try markerData(name)
        let priorBackup = try fileDataIfPresent(backupURL(name).path)
        let written = try writtenData(name)
        guard !(marker != nil && priorBackup != nil),
              !(marker != nil && written != nil),
              !(written != nil && priorBackup == nil) else {
            throw SystemActionsError.io("conflicting backups for \(name)")
        }
        if let marker {
            guard try originalMetadata(name) == nil else {
                throw SystemActionsError.io("conflicting original metadata for absent \(name)")
            }
            if let current = try fileDataIfPresent(path) {
                guard try absentExpectedValues(marker).contains(current) else {
                    throw SystemActionsError.io("cannot verify that Samae created \(name); keeping file")
                }
                guard let info = try fileInfoIfPresent(path), info.st_uid == getuid(),
                      info.st_nlink == 1,
                      info.st_mode & 0o7777 == 0o600 else {
                    throw SystemActionsError.io("\(name) is not a single-link mobile-owned file")
                }
                try fm.removeItem(at: url)
                guard try fileDataIfPresent(path) == nil else { throw SystemActionsError.verifyFailed }
            }
            try fm.removeItem(at: absentMarkerURL(name))
            return
        }
        guard let data = priorBackup else { throw SystemActionsError.io("no backup for \(name)") }
        try validateBackupPlist(data, name: name)
        guard let metadata = try originalMetadata(name),
              let info = try fileInfoIfPresent(path),
              metadataMatches(info, metadata) else {
            throw SystemActionsError.io("\(name) original owner, mode or flags cannot be verified")
        }
        guard let before = try fileDataIfPresent(path) else {
            throw SystemActionsError.io("\(name) disappeared; original metadata cannot be restored")
        }
        if before == data {
            // Keep the original, receipt and metadata together. A later
            // restore remains idempotent and a new apply can reuse the backup.
            return
        }
        guard let written, try writtenExpectedValues(written).contains(before) else {
            throw SystemActionsError.io("\(name) changed after Samae wrote it; keeping file")
        }
        do {
            try PreferenceFileTransaction.replace(
                in: url.deletingLastPathComponent(), fileName: url.lastPathComponent,
                checkpoint: { point in
                    if case .beforeRename = point {
                        guard let current = try fileInfoIfPresent(path),
                              metadataMatches(current, metadata) else {
                            throw SystemActionsError.io("\(name) metadata changed before restoration")
                        }
                    }
                }) { current in
                guard current == before else {
                    throw SystemActionsError.io("\(name) changed before restoration")
                }
                return data
            }
        } catch { throw SystemActionsError.io(error.localizedDescription) }
        guard try fileDataIfPresent(path) == data else { throw SystemActionsError.verifyFailed }
        guard let restored = try fileInfoIfPresent(path),
              metadataMatches(restored, metadata) else { throw SystemActionsError.verifyFailed }
    }

    /// Puts both ScreenTimeAgent.plist files back. For each path, prefers the
    /// in-place .bak created by neutralize; falls back to the app-Documents
    /// copy otherwise. Missing files are skipped silently.
    static func restoreScreenTime() throws {
        try Hotd0g.grant(libraryRoot)
        var lastError: Error?
        var anyRestored = false
        for path in screenTimePaths {
            let name = (path as NSString).lastPathComponent
            let srcURL = URL(fileURLWithPath: path)
            let bakURL = URL(fileURLWithPath: screenTimeBakPath(for: path))
            if try fileInfoIfPresent(bakURL.path) != nil {
                do {
                    guard let info = try fileInfoIfPresent(bakURL.path),
                          info.st_uid == getuid(), info.st_nlink == 1,
                          let data = try fileDataIfPresent(bakURL.path) else {
                        throw SystemActionsError.io("\(name) .bak metadata is unsafe")
                    }
                    try validateBackupPlist(data, name: name)
                    guard try fileInfoIfPresent(path) == nil else {
                        throw SystemActionsError.io("\(name) already exists; keeping both files")
                    }
                    try fm.moveItem(at: bakURL, to: srcURL)
                    let restoredInfo = try fileInfoIfPresent(path)
                    guard restoredInfo?.st_dev == info.st_dev,
                          restoredInfo?.st_ino == info.st_ino,
                          restoredInfo?.st_uid == info.st_uid,
                          restoredInfo?.st_gid == info.st_gid,
                          restoredInfo?.st_mode == info.st_mode,
                          restoredInfo?.st_flags == info.st_flags else {
                        throw SystemActionsError.verifyFailed
                    }
                    guard try fileDataIfPresent(path) == data else { throw SystemActionsError.verifyFailed }
                    if try fileInfoIfPresent(backupURL(name).path) != nil { try fm.removeItem(at: backupURL(name)) }
                    if try fileInfoIfPresent(absentMarkerURL(name).path) != nil { try fm.removeItem(at: absentMarkerURL(name)) }
                    if try fileInfoIfPresent(metadataURL(name).path) != nil { try fm.removeItem(at: metadataURL(name)) }
                    anyRestored = true
                } catch {
                    lastError = SystemActionsError.io("restore from .bak: \(error.localizedDescription)")
                }
                continue
            }
            // Fall back to the Documents backup.
            do {
                let saved = try fileInfoIfPresent(backupURL(name).path)
                let marker = try markerData(name)
                guard saved != nil || marker != nil else { continue }
                throw SystemActionsError.io("\(name) .bak is missing; keep the Documents copy for manual metadata-safe recovery")
            } catch { lastError = error }
        }
        if let e = lastError { throw e }
        if !anyRestored { throw SystemActionsError.io("no Screen Time backup was found") }
    }
    static func restoreWatchCompatibility() throws { try restore(path: nanoPath, name: "com.apple.NanoRegistry.plist") }
}
