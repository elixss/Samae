// SPDX-License-Identifier: GPL-3.0-only
//
//  ResolutionStore.swift
//  Changes the render resolution by writing canvas_width / canvas_height to
//  com.apple.iokit.IOMobileGraphicsFamily.plist. Ported from ResSet, but every
//  read/write goes through Hotd0g and the original plist is backed up first.
//

import Foundation
import UIKit
import Darwin

enum ResolutionError: LocalizedError {
    case outOfBounds
    case verifyFailed
    case io(String)

    var errorDescription: String? {
        switch self {
        case .outOfBounds:
            return L("Resolution is out of the safe range (320×480 to 4096×4096).")
        case .verifyFailed:
            return L("The resolution override could not be verified after writing.")
        case .io(let s):
            return L("Read/write failed: ") + s
        }
    }
}

/// A known device render resolution, loaded from Displays.json.
struct DisplayPreset: Codable, Identifiable, Hashable {
    struct Model: Codable, Hashable { let name: String; let ids: [String] }
    let width: Int
    let height: Int
    var models: [Model] = []

    var id: String { "\(width) × \(height)" }
    var ratio: Double { width == 0 ? 0 : Double(height) / Double(width) }
    var names: String { models.map(\.name).joined(separator: ", ") }

    static let catalog: [DisplayPreset] = {
        guard let url = Bundle.main.url(forResource: "Displays", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let rows = try? JSONDecoder().decode([DisplayPreset].self, from: data) else { return [] }
        return rows.sorted { $0.width < $1.width }
    }()
}

enum ResolutionStore {
    static let plistPath = "/private/var/mobile/Library/Preferences/com.apple.iokit.IOMobileGraphicsFamily.plist"
    private static let dir = "/private/var/mobile/Library/Preferences"
    /// Granting the Library root (not just Preferences) lets a plain write
    /// create the file when it does not exist — the same path PlistStore uses.
    private static let libraryRoot = "/private/var/mobile/Library"
    private static var plistURL: URL { URL(fileURLWithPath: plistPath) }

    private static let fm = FileManager.default

    private static var backupDir: URL {
        fm.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Samae/ResolutionBackup", isDirectory: true)
    }
    private static var backupFile: URL { backupDir.appendingPathComponent("IOMobileGraphicsFamily.plist") }
    private static var writtenFile: URL { backupDir.appendingPathComponent("IOMobileGraphicsFamily.written-by-samae") }
    private static var metadataFile: URL { backupDir.appendingPathComponent("IOMobileGraphicsFamily.original-metadata") }

    private static func originalMetadata() throws -> [String: NSNumber]? {
        guard let data = try appFileDataIfPresent(metadataFile) else { return nil }
        guard let value = try? PropertyListSerialization.propertyList(
                  from: data, options: [], format: nil),
              let record = value as? [String: NSNumber],
              Set(record.keys) == Set(["uid", "gid", "mode", "flags"]) else {
            throw ResolutionError.io("original resolution metadata receipt is invalid")
        }
        return record
    }

    private static func metadataMatches(_ info: stat, _ record: [String: NSNumber]) -> Bool {
        record["uid"]?.int64Value == Int64(info.st_uid) &&
        record["gid"]?.int64Value == Int64(info.st_gid) &&
        record["mode"]?.int64Value == Int64(info.st_mode & 0o7777) &&
        record["flags"]?.int64Value == Int64(info.st_flags)
    }

    private static func ensureOriginalMetadata(backup: Data) throws {
        guard let info = try fileInfoIfPresent(),
              let current = try fileDataIfPresent() else {
            throw ResolutionError.io("resolution plist disappeared before metadata backup")
        }
        if let record = try originalMetadata() {
            guard metadataMatches(info, record) else {
                throw ResolutionError.io("resolution plist owner, mode or flags changed")
            }
            return
        }
        guard current == backup else {
            throw ResolutionError.io("legacy resolution backup has no original metadata receipt")
        }
        let record: [String: NSNumber] = [
            "uid": NSNumber(value: info.st_uid),
            "gid": NSNumber(value: info.st_gid),
            "mode": NSNumber(value: info.st_mode & 0o7777),
            "flags": NSNumber(value: info.st_flags),
        ]
        let bytes = try PropertyListSerialization.data(
            fromPropertyList: record, format: .binary, options: 0)
        try bytes.write(to: metadataFile, options: .atomic)
        guard try appFileDataIfPresent(metadataFile) == bytes else { throw ResolutionError.verifyFailed }
    }
    /// Marks that the plist did not exist before the first change, so Restore
    /// deletes the file instead of writing an empty one back.
    private static var absentMarker: URL { backupDir.appendingPathComponent(".was-absent") }
    private static let absentPending = Data("SamaeAbsentPendingV1\n".utf8)
    private static let absentCreatedPrefix = Data("SamaeAbsentCreatedV1\n".utf8)
    private static let absentPlannedPrefix = Data("SamaeAbsentPlannedV2\n".utf8)
    private static let writtenPrefix = Data("SamaeWrittenV2\n".utf8)

    private static func plannedValues(_ record: Data, prefix: Data) throws -> [Data] {
        guard record.starts(with: prefix),
              let value = try? PropertyListSerialization.propertyList(
                  from: Data(record.dropFirst(prefix.count)), options: [], format: nil),
              let pair = value as? [Data], pair.count == 2, !pair[1].isEmpty else {
            throw ResolutionError.io("write receipt is invalid")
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
            guard !created.isEmpty else { throw ResolutionError.io("empty absent receipt is ambiguous") }
            return [created]
        }
        throw ResolutionError.io("legacy absent marker is ambiguous")
    }

    private static func writtenExpectedValues(_ record: Data) throws -> [Data] {
        if record.starts(with: writtenPrefix) {
            return try plannedValues(record, prefix: writtenPrefix)
        }
        return [record]
    }

    static var hasBackup: Bool {
        fm.fileExists(atPath: backupFile.path) || fm.fileExists(atPath: absentMarker.path)
    }

    /// The device's native resolution in pixels.
    @MainActor
    static var nativePreset: DisplayPreset {
        let b = (UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first?.screen.nativeBounds) ?? .zero
        let w = Int(min(b.width, b.height)), h = Int(max(b.width, b.height))
        if let known = DisplayPreset.catalog.first(where: { $0.width == w && $0.height == h }) { return known }
        return DisplayPreset(width: w, height: h, models: [])
    }

    // MARK: - Read

    private static func fileInfoIfPresent() throws -> stat? {
        var info = stat()
        if plistPath.withCString({ lstat($0, &info) }) != 0 {
            if errno == ENOENT { return nil }
            throw ResolutionError.io("inspect plist: \(String(cString: strerror(errno)))")
        }
        guard info.st_mode & mode_t(S_IFMT) == mode_t(S_IFREG) else {
            throw ResolutionError.io("resolution plist is not a regular file")
        }
        return info
    }

    private static func fileDataIfPresent() throws -> Data? {
        guard try fileInfoIfPresent() != nil else { return nil }
        do { return try Data(contentsOf: plistURL) }
        catch { throw ResolutionError.io("read plist: \(error.localizedDescription)") }
    }

    private static func markerData() throws -> Data? {
        try appFileDataIfPresent(absentMarker)
    }

    private static func appFileDataIfPresent(_ url: URL) throws -> Data? {
        var info = stat()
        if url.path.withCString({ lstat($0, &info) }) != 0 {
            if errno == ENOENT { return nil }
            throw ResolutionError.io("inspect \(url.lastPathComponent): \(String(cString: strerror(errno)))")
        }
        guard info.st_mode & mode_t(S_IFMT) == mode_t(S_IFREG) else {
            throw ResolutionError.io("\(url.lastPathComponent) is not a regular file")
        }
        do { return try Data(contentsOf: url) }
        catch { throw ResolutionError.io("read \(url.lastPathComponent): \(error.localizedDescription)") }
    }

    private static func validateBackupPlist(_ data: Data) throws {
        guard !data.isEmpty,
              (try? PropertyListSerialization.propertyList(from: data, options: [], format: nil)) is [String: Any] else {
            throw ResolutionError.io("resolution backup is not a plist dictionary")
        }
    }

    private static func readDict() throws -> [String: Any] {
        try Hotd0g.grant(libraryRoot)
        guard let data = try fileDataIfPresent() else { return [:] }
        guard !data.isEmpty,
              let dict = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [String: Any]
        else { throw ResolutionError.io("resolution plist is invalid") }
        return dict
    }

    static func currentOverride() -> (width: Int, height: Int)? {
        guard let dict = try? readDict(),
              let w = dict["canvas_width"] as? Int, let h = dict["canvas_height"] as? Int else { return nil }
        return (w, h)
    }

    // MARK: - Write

    static func setResolution(width: Int, height: Int, log: (String) -> Void = { _ in }) throws {
        guard width >= 320, height >= 480, width <= 4096, height <= 4096 else { throw ResolutionError.outOfBounds }
        try Hotd0g.grant(libraryRoot)
        try backupIfNeeded(log: log)

        let before = try fileDataIfPresent()
        var dict = try readDict()
        let existed = before != nil
        dict["canvas_width"] = width
        dict["canvas_height"] = height
        guard let data = try? PropertyListSerialization.data(fromPropertyList: dict, format: .binary, options: 0) else {
            throw ResolutionError.io("encode plist")
        }
        // The shared transaction preserves owner, group, mode and flags of an
        // existing mobile-owned plist and refuses a root-owned target.
        // Backup = old bytes, receipt = intended bytes. The live file tells
        // retry/restore whether the atomic rename committed.
        try recordCreatedFileIfNeeded(data, before: before)
        try recordWrittenFileIfNeeded(data, before: before)
        let metadata = try originalMetadata()
        guard before == nil || metadata != nil else {
            throw ResolutionError.io("original resolution metadata is missing")
        }
        do {
            try PreferenceFileTransaction.replace(
                in: URL(fileURLWithPath: dir, isDirectory: true),
                fileName: plistURL.lastPathComponent,
                checkpoint: { point in
                    if case .beforeRename = point, let metadata {
                        guard let info = try fileInfoIfPresent(),
                              metadataMatches(info, metadata) else {
                            throw ResolutionError.io("resolution metadata changed before replacement")
                        }
                    }
                }) { current in
                guard current == before else {
                    throw ResolutionError.io("resolution plist changed before replacement")
                }
                return data
            }
        }
        catch { throw ResolutionError.io(error.localizedDescription) }
        log(existed ? "updated resolution plist → \(width)×\(height)"
                    : "created resolution plist → \(width)×\(height)")

        guard let check = try? Data(contentsOf: plistURL), check == data else {
            throw ResolutionError.verifyFailed
        }
        if let metadata {
            guard let info = try fileInfoIfPresent(),
                  metadataMatches(info, metadata) else { throw ResolutionError.verifyFailed }
        }
    }

    private static func backupIfNeeded(log: (String) -> Void) throws {
        let priorBackup = try appFileDataIfPresent(backupFile)
        let marker = try markerData()
        let written = try appFileDataIfPresent(writtenFile)
        guard !(priorBackup != nil && marker != nil),
              !(marker != nil && written != nil),
              !(written != nil && priorBackup == nil) else {
            throw ResolutionError.io("conflicting resolution backups")
        }
        if let priorBackup {
            try validateBackupPlist(priorBackup)
            try ensureOriginalMetadata(backup: priorBackup)
            let current = try fileDataIfPresent()
            let expected = try written.map(writtenExpectedValues) ?? []
            guard current == priorBackup || (current != nil && expected.contains(current!)) else {
                throw ResolutionError.io("resolution plist differs from backup and last Samae write")
            }
            return
        }
        if let marker {
            guard try originalMetadata() == nil else {
                throw ResolutionError.io("conflicting original metadata for absent resolution plist")
            }
            let current = try fileDataIfPresent()
            let expected = try absentExpectedValues(marker)
            guard current == nil || expected.contains(current!) else {
                throw ResolutionError.io("resolution plist differs from Samae's pending write")
            }
            return
        }
        try fm.createDirectory(at: backupDir, withIntermediateDirectories: true)
        if let data = try fileDataIfPresent() {
            try validateBackupPlist(data)
            try data.write(to: backupFile, options: .atomic)
            guard try appFileDataIfPresent(backupFile) == data else { throw ResolutionError.verifyFailed }
            try ensureOriginalMetadata(backup: data)
            log("backed up original resolution plist")
        } else {
            guard try originalMetadata() == nil else {
                throw ResolutionError.io("conflicting original metadata for absent resolution plist")
            }
            try absentPending.write(to: absentMarker, options: .atomic)
            guard try markerData() == absentPending else { throw ResolutionError.verifyFailed }
            log("marked resolution plist as originally absent")
        }
    }

    private static func recordCreatedFileIfNeeded(_ data: Data, before: Data?) throws {
        guard let marker = try markerData() else { return }
        _ = try absentExpectedValues(marker)
        let payload = try PropertyListSerialization.data(
            fromPropertyList: [before ?? Data(), data], format: .binary, options: 0)
        let record = absentPlannedPrefix + payload
        try record.write(to: absentMarker, options: .atomic)
        guard try markerData() == record else { throw ResolutionError.verifyFailed }
    }

    private static func recordWrittenFileIfNeeded(_ data: Data, before: Data?) throws {
        guard try appFileDataIfPresent(backupFile) != nil else { return }
        guard let before else { throw ResolutionError.io("existing resolution plist disappeared before write") }
        let payload = try PropertyListSerialization.data(
            fromPropertyList: [before, data], format: .binary, options: 0)
        let record = writtenPrefix + payload
        try record.write(to: writtenFile, options: .atomic)
        guard try appFileDataIfPresent(writtenFile) == record else { throw ResolutionError.verifyFailed }
    }

    /// Restores the original plist (or deletes the file if it did not exist before).
    static func restore(log: (String) -> Void = { _ in }) throws {
        try Hotd0g.grant(libraryRoot)
        let priorBackup = try appFileDataIfPresent(backupFile)
        let marker = try markerData()
        let written = try appFileDataIfPresent(writtenFile)
        guard !(priorBackup != nil && marker != nil),
              !(marker != nil && written != nil),
              !(written != nil && priorBackup == nil) else {
            throw ResolutionError.io("conflicting resolution backups")
        }
        if let data = priorBackup {
            try validateBackupPlist(data)
            guard let metadata = try originalMetadata(),
                  let info = try fileInfoIfPresent(),
                  metadataMatches(info, metadata) else {
                throw ResolutionError.io("original resolution owner, mode or flags cannot be verified")
            }
            guard let before = try fileDataIfPresent() else {
                throw ResolutionError.io("resolution plist disappeared; original metadata cannot be restored")
            }
            if before == data {
                log("original resolution plist was already present")
                return
            }
            guard let written, try writtenExpectedValues(written).contains(before) else {
                throw ResolutionError.io("resolution plist changed after Samae wrote it; keeping file")
            }
            try PreferenceFileTransaction.replace(
                in: URL(fileURLWithPath: dir, isDirectory: true),
                fileName: plistURL.lastPathComponent,
                checkpoint: { point in
                    if case .beforeRename = point {
                        guard let current = try fileInfoIfPresent(),
                              metadataMatches(current, metadata) else {
                            throw ResolutionError.io("resolution metadata changed before restoration")
                        }
                    }
                }) { current in
                guard current == before else {
                    throw ResolutionError.io("resolution plist changed before restoration")
                }
                return data
            }
            guard try fileDataIfPresent() == data else { throw ResolutionError.verifyFailed }
            guard let restored = try fileInfoIfPresent(),
                  metadataMatches(restored, metadata) else { throw ResolutionError.verifyFailed }
            log("restored original resolution plist")
        } else if let marker {
            guard try originalMetadata() == nil else {
                throw ResolutionError.io("conflicting original metadata for absent resolution plist")
            }
            if let current = try fileDataIfPresent() {
                guard try absentExpectedValues(marker).contains(current) else {
                    throw ResolutionError.io("cannot verify that Samae created this plist; keeping file")
                }
                guard let info = try fileInfoIfPresent(), info.st_uid == getuid(),
                      info.st_nlink == 1,
                      info.st_mode & 0o7777 == 0o600 else {
                    throw ResolutionError.io("resolution plist is not a single-link mobile-owned file")
                }
                try fm.removeItem(at: plistURL)
                guard try fileDataIfPresent() == nil else { throw ResolutionError.verifyFailed }
                log("removed resolution plist (was originally absent)")
            }
            try fm.removeItem(at: absentMarker)
        } else {
            throw ResolutionError.io(L("No resolution backup is available."))
        }
    }

    /// Deletes the resolution plist entirely so iOS falls back to the device's
    /// native resolution. Unlike `restore`, this ignores backups — the explicit
    /// "reset" action. Backups are cleared too.
    static func resetResolution(log: (String) -> Void = { _ in }) throws {
        try Hotd0g.grant(libraryRoot)
        if let info = try fileInfoIfPresent() {
            guard info.st_uid == getuid(), info.st_nlink == 1 else {
                throw ResolutionError.io("resolution plist is not a single-link mobile-owned file")
            }
            try fm.removeItem(at: plistURL)
        }
        if try fileInfoIfPresent() != nil {
            throw ResolutionError.io("PARTIAL RESET: resolution plist still exists after removal attempt")
        }
        log("deleted resolution plist")
        for receipt in [backupFile, absentMarker, writtenFile, metadataFile] {
            do {
                if try appFileDataIfPresent(receipt) != nil {
                    try fm.removeItem(at: receipt)
                    guard try appFileDataIfPresent(receipt) == nil else {
                        throw ResolutionError.verifyFailed
                    }
                }
            } catch {
                throw ResolutionError.io(
                    "PARTIAL RESET: live plist is absent, but \(receipt.lastPathComponent) remains or could not be verified (\(error.localizedDescription))")
            }
        }
    }
}
