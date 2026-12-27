// SPDX-License-Identifier: GPL-3.0-only
//
// Native ringtone maker. Only user-selected local media is accepted. The
// on-device registry layout was observed on iPhone18,2 / 24B156; direct
// installation remains opt-in and fails closed on any different layout.
// Erosion-CN's GPLv3 ringtone research informed the registry fields:
// https://github.com/Kianuni/Erosion-CN

import AVFoundation
import CoreFoundation
import CryptoKit
import Darwin
import Foundation

struct NativeRingtoneSource {
    let url: URL
    let name: String
    let duration: Double
    func cleanUp() { try? FileManager.default.removeItem(at: url.deletingLastPathComponent()) }
}

struct NativeRingtoneEncoded {
    let url: URL
    let durationMS: Int64
    func cleanUp() { try? FileManager.default.removeItem(at: url.deletingLastPathComponent()) }
}

struct NativeRingtoneItem: Identifiable {
    let fileName: String
    let displayName: String
    let durationMS: Int64
    let fileExists: Bool
    let ownedBySamae: Bool
    var id: String { fileName }
}

struct NativeRingtoneLibrary {
    let items: [NativeRingtoneItem]
    let canInstall: Bool
    let detail: String
}

enum NativeRingtoneError: LocalizedError {
    case refused(String)
    var errorDescription: String? {
        switch self { case .refused(let text): return text }
    }
}

@_silgen_name("fclonefileat")
private func ringtoneFclonefileat(_ sourceFD: Int32, _ destinationDirectoryFD: Int32,
                                  _ destinationName: UnsafePointer<CChar>,
                                  _ flags: UInt32) -> Int32

enum NativeRingtoneStore {
    private static let fm = FileManager.default
    private static let lock = NSRecursiveLock()
    private static let mediaRoot = "/private/var/mobile/Media"
    private static let itunesPath = mediaRoot + "/iTunes_Control/iTunes"
    private static let ringtonesPath = mediaRoot + "/iTunes_Control/Ringtones"
    private static let plistName = "Ringtones.plist"
    private static let maxPlistBytes = 1_048_576
    private static let maxSourceBytes: Int64 = 256 * 1024 * 1024
    private static let maxToneBytes = 16 * 1024 * 1024
    private static let maxClipSeconds = 38.0
    private static let supportedKeys: Set<String> =
        ["GUID", "Name", "Total Time", "PID", "Protected Content"]

    private static func pruneStaleTemporaryFiles() {
        let cutoff = Date().addingTimeInterval(-24 * 60 * 60)
        for folder in ["SamaeRingtoneSource", "SamaeRingtoneEncoded"] {
            let root = fm.temporaryDirectory
                .appendingPathComponent(folder, isDirectory: true)
            guard let children = try? fm.contentsOfDirectory(
                at: root, includingPropertiesForKeys: [.contentModificationDateKey],
                options: [.skipsHiddenFiles]) else { continue }
            for child in children.prefix(100) {
                guard UUID(uuidString: child.lastPathComponent) != nil,
                      let modified = try? child.resourceValues(
                        forKeys: [.contentModificationDateKey])
                        .contentModificationDate,
                      modified < cutoff else { continue }
                try? fm.removeItem(at: child)
            }
        }
    }

    private static var supportRoot: URL {
        fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Samae/NativeRingtones", isDirectory: true)
    }
    private static var receiptRoot: URL {
        supportRoot.appendingPathComponent("Receipts", isDirectory: true)
    }
    private static var journalURL: URL {
        supportRoot.appendingPathComponent("pending.json")
    }

    private struct Receipt: Codable {
        let fileName: String
        let name: String
        let durationMS: Int64
        let guid: String
        let pid: Int64
        let audioSHA256: String
        let backupID: String
    }

    private enum PendingAction: String, Codable { case install, remove }
    private struct Journal: Codable {
        let action: PendingAction
        let receipt: Receipt
        let before: Data
        let beforeSHA256: String
        let afterSHA256: String
    }

    private final class Library {
        let itunesFD: Int32
        let ringtonesFD: Int32
        let plistFD: Int32
        let plistInfo: stat
        let plistData: Data
        let root: [String: Any]
        let entries: [String: [String: Any]]
        init(itunesFD: Int32, ringtonesFD: Int32, plistFD: Int32,
             plistInfo: stat, plistData: Data, root: [String: Any],
             entries: [String: [String: Any]]) {
            self.itunesFD = itunesFD
            self.ringtonesFD = ringtonesFD
            self.plistFD = plistFD
            self.plistInfo = plistInfo
            self.plistData = plistData
            self.root = root
            self.entries = entries
        }
        deinit {
            _ = close(plistFD)
            _ = close(ringtonesFD)
            _ = close(itunesFD)
        }
    }

    /// Recovery must be able to inspect a truncated or otherwise unparseable
    /// binary plist. This holder checks only the pinned file type, identity and
    /// POSIX ownership; no schema parse occurs before hash comparison.
    private final class RecoveryLibrary {
        let itunesFD: Int32
        let ringtonesFD: Int32
        let plistFD: Int32
        let plistData: Data
        init(itunesFD: Int32, ringtonesFD: Int32,
             plistFD: Int32, plistData: Data) {
            self.itunesFD = itunesFD
            self.ringtonesFD = ringtonesFD
            self.plistFD = plistFD
            self.plistData = plistData
        }
        deinit {
            _ = close(plistFD)
            _ = close(ringtonesFD)
            _ = close(itunesFD)
        }
    }

    private static func fail(_ message: String) -> NativeRingtoneError {
        .refused(message)
    }
    private static func sha256(_ data: Data) -> String {
        SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }
    private static func validLeaf(_ name: String) -> Bool {
        let allowed = CharacterSet(charactersIn:
            "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789._-")
        return !name.isEmpty && name.count < 128 && name != "." && name != ".." &&
            !name.contains("..") && name.unicodeScalars.allSatisfy { allowed.contains($0) }
    }
    private static func validTitle(_ name: String) -> Bool {
        !name.isEmpty && name.count <= 64 && !name.contains("/") &&
            name.unicodeScalars.allSatisfy { !CharacterSet.controlCharacters.contains($0) }
    }
    private static func syncFile(_ url: URL) throws {
        let fd = open(url.path, O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        guard fd >= 0 else { throw fail("Could not verify the local ringtone backup.") }
        defer { _ = close(fd) }
        guard fsync(fd) == 0 else { throw fail("Could not sync the local ringtone backup.") }
    }
    private static func syncDirectory(_ url: URL) throws {
        let fd = open(url.path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        guard fd >= 0 else { throw fail("Could not open the ringtone backup directory.") }
        defer { _ = close(fd) }
        guard fsync(fd) == 0 else { throw fail("Could not sync the ringtone backup directory.") }
    }
    private static func ensureSupport() throws {
        try fm.createDirectory(at: receiptRoot, withIntermediateDirectories: true,
                               attributes: [.posixPermissions: 0o700])
        _ = chmod(supportRoot.path, 0o700)
        _ = chmod(receiptRoot.path, 0o700)
        try syncDirectory(supportRoot)
    }

    // Every parent is opened from a pinned directory FD. Symlink parents and
    // symlink leaves are refused; changing a pathname later cannot redirect an
    // already-open descriptor.
    private static func openDirectory(_ path: String) throws -> Int32 {
        guard path.hasPrefix("/") else { throw fail("The ringtone path is invalid.") }
        var current = open("/", O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        guard current >= 0 else { throw fail("Could not open the data volume.") }
        for component in path.split(separator: "/") {
            guard component != "." && component != ".." else {
                _ = close(current)
                throw fail("The ringtone path contains a parent link.")
            }
            let next = openat(current, String(component),
                              O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
            _ = close(current)
            guard next >= 0 else { throw fail("The ringtone directory is missing or linked.") }
            current = next
        }
        return current
    }

    private static func readRegular(_ fd: Int32, limit: Int) throws -> (Data, stat) {
        var before = stat()
        guard fstat(fd, &before) == 0, (before.st_mode & S_IFMT) == S_IFREG,
              before.st_nlink == 1, before.st_size >= 0,
              before.st_size <= limit else {
            throw fail("The ringtone file is not a bounded regular file.")
        }
        var data = Data()
        data.reserveCapacity(Int(before.st_size))
        var offset: Int64 = 0
        while offset < before.st_size {
            var chunk = [UInt8](repeating: 0,
                count: min(65_536, Int(before.st_size - offset)))
            let got = chunk.withUnsafeMutableBytes {
                pread(fd, $0.baseAddress, $0.count, off_t(offset))
            }
            guard got > 0 else { throw fail("The ringtone file changed while reading.") }
            data.append(contentsOf: chunk.prefix(got))
            offset += Int64(got)
        }
        var after = stat()
        guard fstat(fd, &after) == 0, before.st_dev == after.st_dev,
              before.st_ino == after.st_ino, before.st_size == after.st_size,
              before.st_mtimespec.tv_sec == after.st_mtimespec.tv_sec,
              before.st_mtimespec.tv_nsec == after.st_mtimespec.tv_nsec,
              before.st_ctimespec.tv_sec == after.st_ctimespec.tv_sec,
              before.st_ctimespec.tv_nsec == after.st_ctimespec.tv_nsec else {
            throw fail("The ringtone file changed during the read.")
        }
        return (data, after)
    }

    private static func boolNumber(_ value: Any?) -> Bool {
        guard let number = value as? NSNumber else { return false }
        return CFGetTypeID(number) == CFBooleanGetTypeID()
    }
    private static func integerNumber(_ value: Any?) -> Int64? {
        guard let number = value as? NSNumber,
              CFGetTypeID(number) != CFBooleanGetTypeID(),
              !CFNumberIsFloatType(number) else { return nil }
        return number.int64Value
    }
    private static func checkedEntries(_ value: Any?) throws -> [String: [String: Any]] {
        guard let entries = value as? [String: [String: Any]],
              entries.count <= 2048 else {
            throw fail("The native ringtone library has an unknown format.")
        }
        for (fileName, entry) in entries {
            guard validLeaf(fileName), fileName.hasSuffix(".m4r"),
                  Set(entry.keys) == supportedKeys,
                  let guid = entry["GUID"] as? String, guid.count == 16,
                  guid.unicodeScalars.allSatisfy({
                    CharacterSet(charactersIn: "0123456789ABCDEF").contains($0)
                  }),
                  let title = entry["Name"] as? String, validTitle(title),
                  let duration = integerNumber(entry["Total Time"]),
                  duration > 0, duration <= 86_400_000,
                  // iOS stores PID as a signed Int64; real devices carry a
                  // random high-bit value that reads back negative. Accept any
                  // Int64 (integerNumber already rejects floats and booleans);
                  // do not require it to be positive.
                  integerNumber(entry["PID"]) != nil,
                  boolNumber(entry["Protected Content"]) else {
                throw fail("An existing ringtone entry has an unknown format.")
            }
        }
        return entries
    }

    private static func openLibrary(writable: Bool) throws -> Library {
        try Hotd0g.grant(mediaRoot, writable: writable)
        let itunesFD = try openDirectory(itunesPath)
        do {
            let tonesFD = try openDirectory(ringtonesPath)
            do {
                if writable {
                    var folder = stat()
                    guard fstat(tonesFD, &folder) == 0,
                          (folder.st_mode & S_IFMT) == S_IFDIR,
                          folder.st_uid == getuid(),
                          faccessat(tonesFD, ".", W_OK, 0) == 0 else {
                        throw fail("The native ringtone folder is not writable by the mobile user.")
                    }
                }
                let plistFD = openat(itunesFD, plistName,
                    (writable ? O_RDWR : O_RDONLY) | O_NOFOLLOW | O_CLOEXEC)
                guard plistFD >= 0 else { throw fail("Ringtones.plist is unavailable.") }
                do {
                    let (data, info) = try readRegular(plistFD, limit: maxPlistBytes)
                    if writable {
                        guard info.st_uid == getuid(), (info.st_mode & 0o222) != 0,
                              (info.st_flags & UInt32(UF_IMMUTABLE)) == 0 else {
                            throw fail("The native ringtone list is not mobile-owned and writable.")
                        }
                    }
                    var format: PropertyListSerialization.PropertyListFormat = .binary
                    guard let root = try PropertyListSerialization.propertyList(
                        from: data, options: [], format: &format) as? [String: Any],
                        format == .binary, Set(root.keys) == ["Ringtones"] else {
                        throw fail("The native ringtone plist format differs from the checked iOS 27 format.")
                    }
                    let entries = try checkedEntries(root["Ringtones"])
                    return Library(itunesFD: itunesFD, ringtonesFD: tonesFD,
                                   plistFD: plistFD, plistInfo: info,
                                   plistData: data, root: root, entries: entries)
                } catch {
                    _ = close(plistFD)
                    throw error
                }
            } catch {
                _ = close(tonesFD)
                throw error
            }
        } catch {
            _ = close(itunesFD)
            throw error
        }
    }

    private static func openRecoveryLibrary() throws -> RecoveryLibrary {
        try Hotd0g.grant(mediaRoot, writable: true)
        let itunesFD = try openDirectory(itunesPath)
        do {
            let tonesFD = try openDirectory(ringtonesPath)
            do {
                let plistFD = openat(itunesFD, plistName,
                    O_RDWR | O_NOFOLLOW | O_CLOEXEC)
                guard plistFD >= 0 else {
                    throw fail("The ringtone registry could not be opened for recovery.")
                }
                do {
                    let (data, info) = try readRegular(
                        plistFD, limit: maxPlistBytes)
                    guard info.st_uid == getuid(),
                          (info.st_mode & 0o222) != 0,
                          (info.st_flags & UInt32(UF_IMMUTABLE)) == 0 else {
                        throw fail("The ringtone registry owner or flags changed.")
                    }
                    return RecoveryLibrary(itunesFD: itunesFD,
                                           ringtonesFD: tonesFD,
                                           plistFD: plistFD,
                                           plistData: data)
                } catch {
                    _ = close(plistFD)
                    throw error
                }
            } catch {
                _ = close(tonesFD)
                throw error
            }
        } catch {
            _ = close(itunesFD)
            throw error
        }
    }

    static var hasPendingChange: Bool { fm.fileExists(atPath: journalURL.path) }

    private static func receiptURL(_ fileName: String) -> URL {
        receiptRoot.appendingPathComponent(fileName + ".json")
    }

    private static func receipt(_ fileName: String) -> Receipt? {
        guard validLeaf(fileName),
              let data = try? Data(contentsOf: receiptURL(fileName)),
              data.count <= 16_384 else { return nil }
        return try? JSONDecoder().decode(Receipt.self, from: data)
    }

    private static func persist<T: Encodable>(_ value: T, at url: URL) throws {
        try ensureSupport()
        let data = try JSONEncoder().encode(value)
        guard data.count <= 2 * maxPlistBytes else {
            throw fail("The ringtone recovery record is too large.")
        }
        try data.write(to: url, options: .atomic)
        _ = chmod(url.path, 0o600)
        try syncFile(url)
        try syncDirectory(url.deletingLastPathComponent())
    }

    private static func deleteRecord(_ url: URL) throws {
        if fm.fileExists(atPath: url.path) { try fm.removeItem(at: url) }
        try syncDirectory(url.deletingLastPathComponent())
    }

    private static func loadJournal() throws -> Journal? {
        guard fm.fileExists(atPath: journalURL.path) else { return nil }
        let data = try Data(contentsOf: journalURL)
        guard data.count <= 2 * maxPlistBytes else {
            throw fail("The ringtone recovery record is too large.")
        }
        return try JSONDecoder().decode(Journal.self, from: data)
    }

    static func inspect() throws -> NativeRingtoneLibrary {
        lock.lock(); defer { lock.unlock() }
        let library = try openLibrary(writable: false)
        var items: [NativeRingtoneItem] = []
        for (fileName, entry) in library.entries {
            var info = stat()
            let exists = fstatat(library.ringtonesFD, fileName, &info,
                                 AT_SYMLINK_NOFOLLOW) == 0 &&
                (info.st_mode & S_IFMT) == S_IFREG
            let own = receipt(fileName).map { record in
                record.guid == entry["GUID"] as? String &&
                record.name == entry["Name"] as? String &&
                record.pid == integerNumber(entry["PID"])
            } ?? false
            items.append(NativeRingtoneItem(
                fileName: fileName,
                displayName: entry["Name"] as? String ?? fileName,
                durationMS: integerNumber(entry["Total Time"]) ?? 0,
                fileExists: exists, ownedBySamae: own))
        }
        let canInstall = (try? openLibrary(writable: true)) != nil &&
            !hasPendingChange
        let detail = hasPendingChange
            ? "A previous ringtone change needs recovery before another install."
            : (canInstall ? "Native ringtone library is writable."
                          : "Native ringtone library is read-only. Export remains available.")
        return NativeRingtoneLibrary(
            items: items.sorted {
                $0.displayName.localizedStandardCompare($1.displayName) ==
                    .orderedAscending
            },
            canInstall: canInstall, detail: detail)
    }

    static func stage(_ externalURL: URL) async throws -> NativeRingtoneSource {
        pruneStaleTemporaryFiles()
        let scoped = externalURL.startAccessingSecurityScopedResource()
        defer { if scoped { externalURL.stopAccessingSecurityScopedResource() } }
        let allowedExtensions: Set<String> =
            ["mp3", "m4a", "wav", "flac", "aac", "aiff", "caf", "mp4", "mov"]
        let ext = externalURL.pathExtension.lowercased()
        guard allowedExtensions.contains(ext) else {
            throw fail("Choose an audio file or a video with an audio track.")
        }
        let directory = fm.temporaryDirectory
            .appendingPathComponent("SamaeRingtoneSource", isDirectory: true)
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        try fm.createDirectory(at: directory, withIntermediateDirectories: true)
        let local = directory.appendingPathComponent("selected." + ext)
        do {
            guard fm.createFile(atPath: local.path, contents: nil,
                                attributes: [.posixPermissions: 0o600]) else {
                throw fail("Could not stage the selected file.")
            }
            let input = try FileHandle(forReadingFrom: externalURL)
            let output = try FileHandle(forWritingTo: local)
            defer { try? input.close(); try? output.close() }
            var total: Int64 = 0
            while let chunk = try input.read(upToCount: 1_048_576),
                  !chunk.isEmpty {
                total += Int64(chunk.count)
                guard total <= maxSourceBytes else {
                    throw fail("The selected media file is too large.")
                }
                try output.write(contentsOf: chunk)
            }
            try output.synchronize()
            guard total > 256 else { throw fail("The selected file is empty.") }
            let asset = AVURLAsset(url: local)
            let duration = CMTimeGetSeconds(try await asset.load(.duration))
            let tracks = try await asset.loadTracks(withMediaType: .audio)
            guard duration.isFinite, duration >= 1.0, !tracks.isEmpty else {
                throw fail("The selected file has no usable audio track.")
            }
            let raw = externalURL.deletingPathExtension().lastPathComponent
                .trimmingCharacters(in: .whitespacesAndNewlines)
            let name = validTitle(raw) ? raw : "Custom Ringtone"
            return NativeRingtoneSource(url: local, name: name,
                                        duration: duration)
        } catch {
            try? fm.removeItem(at: directory)
            throw error
        }
    }

    static func transcode(_ source: NativeRingtoneSource,
                          start: Double, length: Double) async throws
                          -> NativeRingtoneEncoded {
        guard start.isFinite, length.isFinite, start >= 0,
              length >= 1, length <= maxClipSeconds,
              start + length <= source.duration + 0.02 else {
            throw fail("Choose a clip between 1 and 38 seconds.")
        }
        let directory = fm.temporaryDirectory
            .appendingPathComponent("SamaeRingtoneEncoded", isDirectory: true)
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        try fm.createDirectory(at: directory, withIntermediateDirectories: true)
        let m4a = directory.appendingPathComponent("ringtone.m4a")
        let m4r = directory.appendingPathComponent("ringtone.m4r")
        do {
            let asset = AVURLAsset(url: source.url)
            guard let exporter = AVAssetExportSession(
                asset: asset, presetName: AVAssetExportPresetAppleM4A) else {
                throw fail("The Apple AAC encoder is unavailable for this file.")
            }
            exporter.timeRange = CMTimeRange(
                start: CMTime(seconds: start, preferredTimescale: 600),
                duration: CMTime(seconds: length, preferredTimescale: 600))
            try await exporter.export(to: m4a, as: .m4a)
            let attrs = try fm.attributesOfItem(atPath: m4a.path)
            guard let size = (attrs[.size] as? NSNumber)?.int64Value,
                  size > 256, size <= maxToneBytes else {
                throw fail("The AAC result is empty or too large.")
            }
            try fm.moveItem(at: m4a, to: m4r)
            let encoded = AVURLAsset(url: m4r)
            let actual = CMTimeGetSeconds(try await encoded.load(.duration))
            let tracks = try await encoded.loadTracks(withMediaType: .audio)
            guard actual.isFinite, actual >= 0.8,
                  actual <= maxClipSeconds + 0.1, !tracks.isEmpty else {
                throw fail("The ringtone output failed its audio check.")
            }
            return NativeRingtoneEncoded(
                url: m4r, durationMS: Int64((actual * 1000).rounded()))
        } catch {
            try? fm.removeItem(at: directory)
            throw error
        }
    }

    private static func newFileName(_ library: Library) throws -> String {
        let alphabet = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
        for _ in 0..<500 {
            let name = String((0..<4).map { _ in alphabet.randomElement()! }) + ".m4r"
            var info = stat()
            if library.entries[name] == nil &&
                fstatat(library.ringtonesFD, name, &info,
                        AT_SYMLINK_NOFOLLOW) != 0 && errno == ENOENT {
                return name
            }
        }
        throw fail("Could not reserve a unique ringtone name.")
    }

    private static func readAudio(ringtonesFD: Int32,
                                  name: String) throws -> Data? {
        guard validLeaf(name), name.hasSuffix(".m4r") else {
            throw fail("The ringtone file name was rejected.")
        }
        let fd = openat(ringtonesFD, name,
                        O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        if fd < 0 && errno == ENOENT { return nil }
        guard fd >= 0 else { throw fail("Could not inspect the ringtone audio file.") }
        defer { _ = close(fd) }
        return try readRegular(fd, limit: maxToneBytes).0
    }

    private static func writeNewAudio(_ library: Library, name: String,
                                      bytes: Data) throws {
        var parent = stat()
        guard fstat(library.ringtonesFD, &parent) == 0,
              (parent.st_mode & S_IFMT) == S_IFDIR,
              parent.st_uid == getuid() else {
            throw fail("The native ringtone folder is not mobile-owned.")
        }
        let fd = openat(library.ringtonesFD, name,
                        O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW | O_CLOEXEC,
                        0o644)
        guard fd >= 0 else { throw fail("Could not create the new ringtone file.") }
        var completed = false
        defer {
            if !completed {
                var created = stat(), named = stat()
                if fstat(fd, &created) == 0 &&
                    fstatat(library.ringtonesFD, name, &named,
                            AT_SYMLINK_NOFOLLOW) == 0 &&
                    created.st_dev == named.st_dev &&
                    created.st_ino == named.st_ino {
                    _ = unlinkat(library.ringtonesFD, name, 0)
                    try? syncFD(library.ringtonesFD)
                }
            }
            _ = close(fd)
        }
        var offset = 0
        try bytes.withUnsafeBytes { raw in
            guard let base = raw.baseAddress else {
                throw fail("The encoded ringtone is empty.")
            }
            while offset < raw.count {
                let count = pwrite(fd, base.advanced(by: offset),
                                   raw.count - offset, off_t(offset))
                guard count > 0 else { throw fail("Could not write the ringtone audio.") }
                offset += count
            }
        }
        guard fsync(fd) == 0 else { throw fail("Could not sync the ringtone audio.") }
        try syncFD(library.ringtonesFD)
        guard let check = try readAudio(ringtonesFD: library.ringtonesFD, name: name),
              check == bytes else {
            throw fail("The new ringtone audio did not match its source.")
        }
        completed = true
    }

    private static func syncFD(_ fd: Int32) throws {
        guard fsync(fd) == 0 else { throw fail("Could not sync the ringtone directory.") }
    }

    // Preserve the live plist's inode, owner, mode and protection attributes.
    // The durable journal is written before this exact in-place pwrite.
    private static func writePlist(_ library: Library, expected: Data,
                                   newBytes: Data) throws {
        guard newBytes.count <= maxPlistBytes,
              flock(library.plistFD, LOCK_EX | LOCK_NB) == 0 else {
            throw fail("The ringtone registry is busy or oversized.")
        }
        defer { _ = flock(library.plistFD, LOCK_UN) }
        let (current, info) = try readRegular(library.plistFD,
                                             limit: maxPlistBytes)
        guard current == expected,
              info.st_dev == library.plistInfo.st_dev,
              info.st_ino == library.plistInfo.st_ino,
              info.st_uid == getuid(), (info.st_mode & 0o222) != 0 else {
            throw fail("Ringtones.plist changed before the write.")
        }
        let pathFD = openat(library.itunesFD, plistName,
                            O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        guard pathFD >= 0 else { throw fail("Ringtones.plist moved before the write.") }
        var pathInfo = stat()
        let stillSame = fstat(pathFD, &pathInfo) == 0 &&
            pathInfo.st_dev == info.st_dev && pathInfo.st_ino == info.st_ino
        _ = close(pathFD)
        guard stillSame else { throw fail("Ringtones.plist was replaced before the write.") }

        try newBytes.withUnsafeBytes { raw in
            guard let base = raw.baseAddress else {
                throw fail("The new ringtone registry is empty.")
            }
            var offset = 0
            while offset < raw.count {
                let count = pwrite(library.plistFD,
                                   base.advanced(by: offset),
                                   raw.count - offset, off_t(offset))
                guard count > 0 else { throw fail("Ringtones.plist write failed.") }
                offset += count
            }
        }
        guard ftruncate(library.plistFD, off_t(newBytes.count)) == 0,
              fsync(library.plistFD) == 0 else {
            throw fail("Ringtones.plist could not be completed and synced.")
        }
        let (check, after) = try readRegular(library.plistFD,
                                             limit: maxPlistBytes)
        guard check == newBytes, after.st_ino == info.st_ino,
              after.st_dev == info.st_dev else {
            throw fail("Ringtones.plist readback did not match.")
        }
        let liveFD = openat(library.itunesFD, plistName,
                            O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        guard liveFD >= 0 else {
            throw fail("Ringtones.plist moved after the write.")
        }
        defer { _ = close(liveFD) }
        let (liveData, liveInfo) = try readRegular(liveFD,
                                                 limit: maxPlistBytes)
        guard liveInfo.st_dev == info.st_dev,
              liveInfo.st_ino == info.st_ino,
              liveData == newBytes else {
            throw fail("The active ringtone registry did not match the write.")
        }
        try syncFD(library.itunesFD)
    }

    private static func backupOriginalPlist(_ data: Data,
                                             id: String) throws {
        let backups = supportRoot.appendingPathComponent("OriginalPlists",
                                                         isDirectory: true)
        try fm.createDirectory(at: backups, withIntermediateDirectories: true,
                               attributes: [.posixPermissions: 0o700])
        _ = chmod(backups.path, 0o700)
        let url = backups.appendingPathComponent(id + ".plist")
        guard !fm.fileExists(atPath: url.path) else {
            throw fail("The ringtone backup ID already exists.")
        }
        try data.write(to: url, options: .atomic)
        _ = chmod(url.path, 0o600)
        try syncFile(url)
        try syncDirectory(backups)
    }

    static func install(_ encoded: NativeRingtoneEncoded,
                        title rawTitle: String) throws -> NativeRingtoneItem {
        lock.lock(); defer { lock.unlock() }
        let title = rawTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        guard validTitle(title), encoded.durationMS > 0,
              encoded.durationMS <= 38_000 else {
            throw fail("Choose a short ringtone name and a clip up to 38 seconds.")
        }
        guard !hasPendingChange else {
            throw fail("Resolve the pending ringtone change first.")
        }
        let library = try openLibrary(writable: true)
        let fileName = try newFileName(library)
        let encodedData = try Data(contentsOf: encoded.url)
        guard encodedData.count > 256,
              encodedData.count <= maxToneBytes else {
            throw fail("The encoded ringtone is empty or too large.")
        }
        let guid = String(UUID().uuidString.replacingOccurrences(
            of: "-", with: "").prefix(16)).uppercased()
        let pid = Int64.random(in: 100_000_000_000_000_000...Int64.max)
        let backupID = UUID().uuidString
        let record = Receipt(fileName: fileName, name: title,
                             durationMS: encoded.durationMS, guid: guid,
                             pid: pid, audioSHA256: sha256(encodedData),
                             backupID: backupID)
        var entries = library.entries
        entries[fileName] = [
            "GUID": guid, "Name": title,
            "Total Time": NSNumber(value: encoded.durationMS),
            "PID": NSNumber(value: pid),
            "Protected Content": false,
        ]
        var root = library.root
        root["Ringtones"] = entries
        let newBytes = try PropertyListSerialization.data(
            fromPropertyList: root, format: .binary, options: 0)
        guard newBytes.count <= maxPlistBytes else {
            throw fail("The updated ringtone registry is too large.")
        }
        try backupOriginalPlist(library.plistData, id: backupID)
        let journal = Journal(
            action: .install, receipt: record, before: library.plistData,
            beforeSHA256: sha256(library.plistData),
            afterSHA256: sha256(newBytes))
        try persist(journal, at: journalURL)
        do {
            try writeNewAudio(library, name: fileName, bytes: encodedData)
        } catch {
            // Before the registry write, a missing/original registry state
            // can be resolved without touching any pre-existing ringtone.
            _ = try? recoverPending()
            throw error
        }
        try writePlist(library, expected: library.plistData,
                       newBytes: newBytes)
        try persist(record, at: receiptURL(fileName))
        // The ringtone and receipt are already verified. A failed journal
        // cleanup is recoverable on the next visit; it must not be reported
        // as if the system write had failed.
        try? deleteRecord(journalURL)
        return NativeRingtoneItem(fileName: fileName,
                                  displayName: title,
                                  durationMS: encoded.durationMS,
                                  fileExists: true, ownedBySamae: true)
    }

    private static func removeMatchingAudio(ringtonesFD: Int32,
                                            receipt: Receipt) throws {
        let fd = openat(ringtonesFD, receipt.fileName,
                        O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        if fd < 0 && errno == ENOENT { return }
        guard fd >= 0 else { throw fail("Could not inspect the ringtone audio.") }
        defer { _ = close(fd) }
        let (bytes, pinned) = try readRegular(fd, limit: maxToneBytes)
        guard sha256(bytes) == receipt.audioSHA256 else {
            throw fail("The ringtone audio changed; no file was removed.")
        }
        var named = stat()
        guard fstatat(ringtonesFD, receipt.fileName, &named,
                      AT_SYMLINK_NOFOLLOW) == 0,
              named.st_dev == pinned.st_dev,
              named.st_ino == pinned.st_ino,
              named.st_size == pinned.st_size,
              named.st_mtimespec.tv_sec == pinned.st_mtimespec.tv_sec,
              named.st_mtimespec.tv_nsec == pinned.st_mtimespec.tv_nsec else {
            throw fail("The ringtone audio was replaced before removal.")
        }
        guard unlinkat(ringtonesFD, receipt.fileName, 0) == 0 else {
            throw fail("Could not remove the ringtone audio.")
        }
        try syncFD(ringtonesFD)
    }

    static func removeOwned(_ item: NativeRingtoneItem) throws {
        lock.lock(); defer { lock.unlock() }
        guard !hasPendingChange,
              let record = receipt(item.fileName),
              record.fileName == item.fileName else {
            throw fail("Only a ringtone imported by Samae can be removed.")
        }
        let library = try openLibrary(writable: true)
        if let entry = library.entries[item.fileName] {
            guard entry["GUID"] as? String == record.guid,
                  entry["Name"] as? String == record.name,
                  integerNumber(entry["PID"]) == record.pid,
                  integerNumber(entry["Total Time"]) == record.durationMS else {
                throw fail("The ringtone registry entry changed; nothing was removed.")
            }
            guard let bytes = try readAudio(ringtonesFD: library.ringtonesFD,
                                            name: item.fileName),
                  sha256(bytes) == record.audioSHA256 else {
                throw fail("The ringtone audio changed; nothing was removed.")
            }
            var entries = library.entries
            entries.removeValue(forKey: item.fileName)
            var root = library.root
            root["Ringtones"] = entries
            let newBytes = try PropertyListSerialization.data(
                fromPropertyList: root, format: .binary, options: 0)
            let journal = Journal(action: .remove, receipt: record,
                                  before: library.plistData,
                                  beforeSHA256: sha256(library.plistData),
                                  afterSHA256: sha256(newBytes))
            try persist(journal, at: journalURL)
            try writePlist(library, expected: library.plistData,
                           newBytes: newBytes)
        }
        try removeMatchingAudio(ringtonesFD: library.ringtonesFD, receipt: record)
        try deleteRecord(receiptURL(item.fileName))
        if hasPendingChange { try? deleteRecord(journalURL) }
    }

    /// Lenient read of the registered file names from any binary plist whose
    /// top-level shape is the observed `Ringtones` dictionary. Returns nil when
    /// the bytes do not parse, so callers can refuse to act on unknown data.
    private static func parseRingtoneNames(_ data: Data) -> Set<String>? {
        var format: PropertyListSerialization.PropertyListFormat = .binary
        guard let root = try? PropertyListSerialization.propertyList(
                from: data, options: [], format: &format) as? [String: Any],
              let tones = root["Ringtones"] as? [String: Any] else { return nil }
        return Set(tones.keys)
    }

    // Preserve a partial or mismatched orphan tone in private storage before it
    // is unlinked, so a failed install never silently destroys bytes.
    private static func archiveQuarantine(_ data: Data, id: String,
                                          fileName: String) throws {
        let dir = supportRoot.appendingPathComponent("QuarantinedTones",
                                                     isDirectory: true)
        try fm.createDirectory(at: dir, withIntermediateDirectories: true,
                               attributes: [.posixPermissions: 0o700])
        _ = chmod(dir.path, 0o700)
        let safe = validLeaf(fileName) ? fileName : "tone.m4r"
        let url = dir.appendingPathComponent(id + "-" + safe)
        guard !fm.fileExists(atPath: url.path) else { return }
        try data.write(to: url, options: .atomic)
        _ = chmod(url.path, 0o600)
        try syncFile(url)
        try syncDirectory(dir)
    }

    /// Remove the newly reserved audio file from a failed/interrupted install.
    /// The name was reserved by `newFileName` and so is absent from the live
    /// registry; this is verified against `referencedNames` before any unlink,
    /// and any non-matching content is archived first for manual review.
    private static func discardOrphanNewAudio(ringtonesFD: Int32,
                                              referencedNames: Set<String>?,
                                              receipt: Receipt) throws {
        let name = receipt.fileName
        guard validLeaf(name), name.hasSuffix(".m4r") else {
            throw fail("The pending ringtone name is invalid; recovery was stopped.")
        }
        guard let names = referencedNames else {
            throw fail("The original ringtone list could not be read; recovery was stopped.")
        }
        guard !names.contains(name) else {
            throw fail("The pending ringtone is still registered; recovery was stopped.")
        }
        let fd = openat(ringtonesFD, name, O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        if fd < 0 && errno == ENOENT { return }
        guard fd >= 0 else { throw fail("Could not inspect the orphaned ringtone audio.") }
        let bytes: Data, pinned: stat
        do { (bytes, pinned) = try readRegular(fd, limit: maxToneBytes) }
        catch { _ = close(fd); throw error }
        _ = close(fd)
        if sha256(bytes) != receipt.audioSHA256 {
            try archiveQuarantine(bytes, id: receipt.backupID, fileName: name)
        }
        var named = stat()
        guard fstatat(ringtonesFD, name, &named, AT_SYMLINK_NOFOLLOW) == 0,
              (named.st_mode & S_IFMT) == S_IFREG,
              named.st_dev == pinned.st_dev, named.st_ino == pinned.st_ino else {
            throw fail("The orphaned ringtone was replaced before cleanup.")
        }
        guard unlinkat(ringtonesFD, name, 0) == 0 else {
            throw fail("Could not remove the orphaned ringtone audio.")
        }
        try syncFD(ringtonesFD)
    }

    /// Restore hash-verified original bytes into the pinned plist descriptor.
    /// Used only when the live registry no longer parses; the write is gated by
    /// owner/mode/immutable flags, the pinned inode and a path-identity recheck,
    /// and confirmed by readback.
    private static func rawRestorePlist(_ lib: RecoveryLibrary, bytes: Data,
                                        expectedSHA: String) throws {
        guard bytes.count <= maxPlistBytes else {
            throw fail("The recovery backup is too large.")
        }
        guard sha256(bytes) == expectedSHA else {
            throw fail("The recovery backup failed its integrity check.")
        }
        guard flock(lib.plistFD, LOCK_EX | LOCK_NB) == 0 else {
            throw fail("The ringtone registry is busy.")
        }
        defer { _ = flock(lib.plistFD, LOCK_UN) }
        var info = stat()
        guard fstat(lib.plistFD, &info) == 0,
              (info.st_mode & S_IFMT) == S_IFREG, info.st_nlink == 1,
              info.st_uid == getuid(), (info.st_mode & 0o222) != 0,
              (info.st_flags & UInt32(UF_IMMUTABLE)) == 0 else {
            throw fail("The ringtone registry owner or flags changed.")
        }
        let pathFD = openat(lib.itunesFD, plistName,
                            O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        guard pathFD >= 0 else { throw fail("Ringtones.plist moved before recovery.") }
        var pathInfo = stat()
        let sameFile = fstat(pathFD, &pathInfo) == 0 &&
            pathInfo.st_dev == info.st_dev && pathInfo.st_ino == info.st_ino
        _ = close(pathFD)
        guard sameFile else { throw fail("Ringtones.plist was replaced before recovery.") }
        try bytes.withUnsafeBytes { raw in
            guard let base = raw.baseAddress else {
                throw fail("The recovery backup is empty.")
            }
            var offset = 0
            while offset < raw.count {
                let count = pwrite(lib.plistFD, base.advanced(by: offset),
                                   raw.count - offset, off_t(offset))
                guard count > 0 else { throw fail("The recovery write failed.") }
                offset += count
            }
        }
        guard ftruncate(lib.plistFD, off_t(bytes.count)) == 0,
              fsync(lib.plistFD) == 0 else {
            throw fail("The recovery write could not be completed and synced.")
        }
        let (check, after) = try readRegular(lib.plistFD, limit: maxPlistBytes)
        guard check == bytes, after.st_ino == info.st_ino,
              after.st_dev == info.st_dev else {
            throw fail("The recovery readback did not match.")
        }
        try syncFD(lib.itunesFD)
    }

    /// Resolve only known complete states. Unknown or partially written bytes
    /// retain the journal and original backup for explicit manual review.
    static func recoverPending() throws -> String {
        lock.lock(); defer { lock.unlock() }
        guard let journal = try loadJournal() else {
            return "No ringtone change needs recovery."
        }
        // The normal path needs the live registry to parse as the checked iOS
        // 27 schema. A crash between the in-place pwrite and ftruncate can leave
        // bytes that no longer parse; fall back to a schema-free raw recovery.
        if let library = try? openLibrary(writable: true) {
            return try recoverWithLibrary(library, journal: journal)
        }
        return try recoverRaw(journal)
    }

    private static func recoverWithLibrary(_ library: Library,
                                           journal: Journal) throws -> String {
        let current = sha256(library.plistData)
        switch journal.action {
        case .install:
            if current == journal.beforeSHA256 {
                // The registry never changed: the reserved audio file is an
                // orphan. Remove it even if its bytes are partial/mismatched;
                // a hash mismatch here must not block recovery.
                try discardOrphanNewAudio(ringtonesFD: library.ringtonesFD,
                                          referencedNames: Set(library.entries.keys),
                                          receipt: journal.receipt)
                try deleteRecord(journalURL)
                return "The incomplete install was cancelled."
            }
            if current == journal.afterSHA256 {
                guard let audio = try readAudio(ringtonesFD: library.ringtonesFD,
                                                name: journal.receipt.fileName),
                      sha256(audio) == journal.receipt.audioSHA256 else {
                    throw fail("The ringtone audio differs; recovery was stopped.")
                }
                try persist(journal.receipt,
                            at: receiptURL(journal.receipt.fileName))
                try deleteRecord(journalURL)
                return "The verified ringtone install was finalized."
            }
        case .remove:
            if current == journal.beforeSHA256 {
                try deleteRecord(journalURL)
                return "The incomplete removal was cancelled."
            }
            if current == journal.afterSHA256 {
                try removeMatchingAudio(ringtonesFD: library.ringtonesFD,
                                        receipt: journal.receipt)
                try deleteRecord(receiptURL(journal.receipt.fileName))
                try deleteRecord(journalURL)
                return "The verified ringtone removal was finalized."
            }
        }
        throw fail("Ringtones.plist differs from both verified states. The recovery backup was preserved for manual review.")
    }

    /// Schema-free recovery for a registry whose bytes no longer parse. No
    /// parse happens before the journalled SHA-256 gates choose the action, and
    /// the original is restored only from the hash-verified journal snapshot.
    private static func recoverRaw(_ journal: Journal) throws -> String {
        let lib = try openRecoveryLibrary()
        let current = sha256(lib.plistData)
        let beforeNames = parseRingtoneNames(journal.before)
        switch journal.action {
        case .install:
            if current == journal.beforeSHA256 {
                try discardOrphanNewAudio(ringtonesFD: lib.ringtonesFD,
                                          referencedNames: beforeNames,
                                          receipt: journal.receipt)
                try deleteRecord(journalURL)
                return "The incomplete install was cancelled."
            }
            if current == journal.afterSHA256 {
                guard let audio = try readAudio(ringtonesFD: lib.ringtonesFD,
                                                name: journal.receipt.fileName),
                      sha256(audio) == journal.receipt.audioSHA256 else {
                    throw fail("The ringtone audio differs; recovery was stopped.")
                }
                try persist(journal.receipt,
                            at: receiptURL(journal.receipt.fileName))
                try deleteRecord(journalURL)
                return "The verified ringtone install was finalized."
            }
            // Interrupted plist write: restore the hash-verified original and
            // discard the orphaned new audio file.
            try rawRestorePlist(lib, bytes: journal.before,
                                expectedSHA: journal.beforeSHA256)
            try discardOrphanNewAudio(ringtonesFD: lib.ringtonesFD,
                                      referencedNames: beforeNames,
                                      receipt: journal.receipt)
            try deleteRecord(journalURL)
            return "The interrupted install was rolled back to the original ringtone list."
        case .remove:
            if current == journal.beforeSHA256 {
                try deleteRecord(journalURL)
                return "The incomplete removal was cancelled."
            }
            if current == journal.afterSHA256 {
                try removeMatchingAudio(ringtonesFD: lib.ringtonesFD,
                                        receipt: journal.receipt)
                try deleteRecord(receiptURL(journal.receipt.fileName))
                try deleteRecord(journalURL)
                return "The verified ringtone removal was finalized."
            }
            // Interrupted plist write: restore the hash-verified original. The
            // entry and its audio are both preserved.
            try rawRestorePlist(lib, bytes: journal.before,
                                expectedSHA: journal.beforeSHA256)
            try deleteRecord(journalURL)
            return "The interrupted removal was rolled back to the original ringtone list."
        }
    }
}
