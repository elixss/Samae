// SPDX-License-Identifier: GPL-3.0-only
// App-owned Documents and Library/Preferences snapshots. This deliberately
// excludes caches, app bundles, other apps' groups, and arbitrary paths.

import CryptoKit
import Darwin
import Foundation
import ZIPFoundation

struct AppDataTarget: Identifiable, Hashable {
    let bundleID: String
    let name: String
    var id: String { bundleID }
}

struct AppDataSnapshot: Identifiable, Hashable {
    let id: String
    let bundleID: String
    let createdAt: Date
    let fileCount: Int
    let bytes: Int64
    let skippedLinks: Int
    var folder: URL { AppDataBackupStore.root.appendingPathComponent(bundleID, isDirectory: true)
        .appendingPathComponent(id, isDirectory: true) }
}

enum AppDataBackupError: LocalizedError {
    case invalid(String)
    case io(String)
    var errorDescription: String? {
        switch self {
        case .invalid(let message), .io(let message): return message
        }
    }
}

enum AppDataBackupStore {
    static let maxFileBytes: Int64 = 64 * 1024 * 1024
    static let maxTotalBytes: Int64 = 512 * 1024 * 1024
    static let maxFiles = 8_192
    private static let fm = FileManager.default
    private static let operationLock = NSRecursiveLock()
    private static let folderName = "Samae/AppDataBackups"

    static var root: URL {
        let support = fm.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        return support.appendingPathComponent(folderName, isDirectory: true)
    }

    struct FileRecord: Codable, Hashable {
        let path: String
        let size: Int64
        let sha256: String
    }

    struct Manifest: Codable {
        let version: Int
        let bundleID: String
        let createdAt: Date
        let sourceOS: String
        let containerUUID: String
        let skippedLinks: Int
        let files: [FileRecord]
    }

    private struct RestoreJournal: Codable {
        let bundleID: String
        let containerUUID: String
        let backupID: String
        let safetyID: String
        let paths: [String]
    }

    private static var journalURL: URL { root.appendingPathComponent(".active-restore.json") }
    private static var unresolvedRoot: URL { root.appendingPathComponent("Unresolved", isDirectory: true) }

    private final class PinnedContainer {
        let path: String
        let fd: Int32
        let device: dev_t
        let inode: ino_t
        init(path: String, fd: Int32, info: stat) {
            self.path = path
            self.fd = fd
            self.device = info.st_dev
            self.inode = info.st_ino
        }
        deinit { _ = close(fd) }
    }

    static func targets() -> [AppDataTarget] {
        let own = Bundle.main.bundleIdentifier
        var seen = Set<String>()
        return AppCatalog.entries()
            .filter { $0.bundleID != own && !$0.bundleID.hasPrefix("com.apple.")
                && validBundleID($0.bundleID) && seen.insert($0.bundleID).inserted }
            .map { AppDataTarget(bundleID: $0.bundleID,
                                 name: $0.name.isEmpty ? $0.bundleID : $0.name) }
            .sorted { $0.name.localizedCaseInsensitiveCompare($1.name) == .orderedAscending }
    }

    private static func validBundleID(_ id: String) -> Bool {
        !id.isEmpty && id.count < 255 && id.contains(".") &&
            id.unicodeScalars.allSatisfy {
                CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789._-")
                    .contains($0)
            } && !id.contains("..")
    }

    private static func pinnedXattr(_ fd: Int32, name: String) throws -> Data? {
        let length = fgetxattr(fd, name, nil, 0, 0, 0)
        if length < 0 {
            if [ENOATTR, ENOTSUP, EPERM, EACCES].contains(errno) { return nil }
            throw AppDataBackupError.io(L("Could not inspect the app container identity attribute."))
        }
        guard length > 0 else { return nil }
        guard length <= 4096 else {
            throw AppDataBackupError.invalid(L("The app container identity attribute is oversized."))
        }
        var value = Data(count: length)
        let read = value.withUnsafeMutableBytes { raw -> Int in
            fgetxattr(fd, name, raw.baseAddress, raw.count, 0, 0)
        }
        guard read == length else {
            throw AppDataBackupError.invalid(L("The app container identity attribute changed while reading it."))
        }
        return value
    }

    private static func strictXattrIdentifier(_ data: Data,
                                              structured: Bool) throws -> String {
        var bytes = Array(data)
        while bytes.last == 0 { bytes.removeLast() }
        guard !bytes.contains(0), let text = String(bytes: bytes, encoding: .utf8) else {
            throw AppDataBackupError.invalid(L("The app container identity attribute is malformed."))
        }
        if !structured {
            let id = text.trimmingCharacters(in: .whitespacesAndNewlines)
            guard validBundleID(id), id == text else {
                throw AppDataBackupError.invalid(L("The app container identifier attribute is malformed."))
            }
            return id
        }
        // iOS 27.2+ stores a text record with one `identifier:` line and an
        // internal MCM UUID. The latter is not the container directory UUID
        // (verified on iPhone18,2/24B156), so validate its format only.
        let lines = text.components(separatedBy: .newlines)
            .map { $0.trimmingCharacters(in: .whitespaces) }
        let identifiers = lines.filter { $0.hasPrefix("identifier:") }
            .map { String($0.dropFirst("identifier:".count)).trimmingCharacters(in: .whitespaces) }
        let uuids = lines.filter { $0.hasPrefix("uuid:") }
            .map { String($0.dropFirst("uuid:".count)).trimmingCharacters(in: .whitespaces) }
        guard identifiers.count == 1, validBundleID(identifiers[0]),
              uuids.count <= 1,
              uuids.isEmpty || UUID(uuidString: uuids[0]) != nil else {
            throw AppDataBackupError.invalid(L("The app container identity record is ambiguous."))
        }
        return identifiers[0]
    }

    /// Resolve the current app container again for every operation. A backup
    /// never grants authority over a path saved in its manifest.
    private static func container(for target: AppDataTarget,
                                  requireIndependentQuery: Bool = false) throws -> PinnedContainer {
        guard target.bundleID != Bundle.main.bundleIdentifier,
              validBundleID(target.bundleID),
              let path = ContainerLookup.dataContainer(forApp: target.bundleID) else {
            throw AppDataBackupError.invalid(L("The app data container could not be located."))
        }
        let base = ContainerLookup.dataRoot + "/"
        guard path.hasPrefix(base), UUID(uuidString: String(path.dropFirst(base.count))) != nil,
              let pathInfo = fileInfo(path), (pathInfo.st_mode & S_IFMT) == S_IFDIR else {
            throw AppDataBackupError.invalid(L("The app data container identity did not match."))
        }
        let fd = open(path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        guard fd >= 0 else {
            throw AppDataBackupError.io(L("The app data container could not be opened safely."))
        }
        var pinned = stat()
        guard fstat(fd, &pinned) == 0, (pinned.st_mode & S_IFMT) == S_IFDIR,
              pinned.st_ino == pathInfo.st_ino, pinned.st_dev == pathInfo.st_dev else {
            _ = close(fd)
            throw AppDataBackupError.invalid(L("The app data container changed while opening it."))
        }
        do {
            // MCM attributes are bound to this pinned directory even when
            // the metadata plist is root-only (iOS 27.2+). Preferences files
            // are never used as identity evidence for a restore.
            var evidence: [String] = []
            if let raw = try pinnedXattr(fd, name: "com.apple.containermanager.identifier") {
                evidence.append(try strictXattrIdentifier(raw, structured: false))
            }
            if let raw = try pinnedXattr(fd, name: "com.apple.containermanager.identity") {
                evidence.append(try strictXattrIdentifier(raw, structured: true))
            }
            let metadataFD = openat(fd, ".com.apple.mobile_container_manager.metadata.plist",
                                    O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
            if metadataFD >= 0 {
                defer { _ = close(metadataFD) }
                let bytes = try readPinnedFile(metadataFD, limit: 1_048_576)
                guard let metadata = try PropertyListSerialization.propertyList(
                    from: bytes, options: [], format: nil) as? [String: Any],
                      let id = metadata["MCMMetadataIdentifier"] as? String,
                      validBundleID(id) else {
                    throw AppDataBackupError.invalid(L("The app container MCM metadata is malformed."))
                }
                evidence.append(id)
            } else if ![ENOENT, EACCES, EPERM].contains(errno) {
                throw AppDataBackupError.io(L("Could not inspect the app container MCM metadata."))
            }
            guard !evidence.isEmpty, evidence.allSatisfy({ $0 == target.bundleID }) else {
                throw AppDataBackupError.invalid(L("The app container MCM identity did not match."))
            }
            if requireIndependentQuery {
                let queryMatches = path.withCString { pathPointer in
                    target.bundleID.withCString { identifierPointer in
                        samae_appdata_mcm_query_matches(pathPointer, identifierPointer, fd)
                    }
                }
                guard queryMatches == 1 else {
                    throw AppDataBackupError.invalid(L("Container Manager could not independently confirm this app data folder."))
                }
            }
            return PinnedContainer(path: path, fd: fd, info: pinned)
        } catch {
            _ = close(fd)
            throw error
        }
    }

    private static func fileInfo(_ path: String) -> stat? {
        var info = stat()
        return lstat(path, &info) == 0 ? info : nil
    }

    /// Read-only preflight for the stricter Restore path. Backup needs one
    /// pinned MCM identity; Restore requires a fresh independent MCM query.
    static func verifyRestoreIdentity(for target: AppDataTarget) throws {
        _ = try container(for: target, requireIndependentQuery: true)
    }

    private static func pinDirectory(_ path: String) throws -> PinnedContainer {
        guard let before = fileInfo(path), (before.st_mode & S_IFMT) == S_IFDIR else {
            throw AppDataBackupError.invalid(L("An app backup directory was replaced."))
        }
        let fd = open(path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        guard fd >= 0 else {
            throw AppDataBackupError.io(L("Could not open an app backup directory safely."))
        }
        var after = stat()
        guard fstat(fd, &after) == 0, after.st_ino == before.st_ino,
              after.st_dev == before.st_dev, (after.st_mode & S_IFMT) == S_IFDIR else {
            _ = close(fd)
            throw AppDataBackupError.invalid(L("An app backup directory changed while opening it."))
        }
        return PinnedContainer(path: path, fd: fd, info: after)
    }

    private static func hash(_ data: Data) -> String {
        SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }

    private static func encoder() -> JSONEncoder {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        encoder.outputFormatting = [.sortedKeys]
        return encoder
    }

    private static func decoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return decoder
    }

    private static func ensureRoot() throws {
        try fm.createDirectory(at: root, withIntermediateDirectories: true,
                               attributes: [.posixPermissions: 0o700])
        var resource = URLResourceValues()
        resource.isExcludedFromBackup = true
        var url = root
        try url.setResourceValues(resource)
    }

    private static func syncPath(_ path: String, directory: Bool) throws {
        let flags = O_RDONLY | O_NOFOLLOW | O_CLOEXEC | (directory ? O_DIRECTORY : 0)
        let fd = open(path, flags)
        guard fd >= 0 else { throw AppDataBackupError.io(L("Could not durably open the app backup.")) }
        defer { _ = close(fd) }
        guard fsync(fd) == 0 else {
            throw AppDataBackupError.io(L("Could not durably save the app backup."))
        }
    }

    private static func syncSnapshot(_ stage: URL, files: [FileRecord]) throws {
        var directories: Set<String> = [stage.path]
        for record in files {
            let file = stage.appendingPathComponent(record.path)
            try syncPath(file.path, directory: false)
            var parent = file.deletingLastPathComponent()
            while parent.path.hasPrefix(stage.path + "/") {
                directories.insert(parent.path)
                parent = parent.deletingLastPathComponent()
            }
        }
        try syncPath(stage.appendingPathComponent("manifest.json").path,
                     directory: false)
        for path in directories.sorted(by: { $0.count > $1.count }) {
            try syncPath(path, directory: true)
        }
    }

    private static func persistJournal(_ journal: RestoreJournal) throws {
        try encoder().encode(journal).write(to: journalURL, options: .atomic)
        try syncPath(journalURL.path, directory: false)
        try syncPath(root.path, directory: true)
    }

    private static func clearJournal() throws {
        try fm.removeItem(at: journalURL)
        try syncPath(root.path, directory: true)
    }

    private static func allowed(_ relative: String) -> Bool {
        guard !relative.unicodeScalars.contains(where: { CharacterSet.controlCharacters.contains($0) }) else {
            return false
        }
        let parts = relative.split(separator: "/", omittingEmptySubsequences: false)
        guard parts.count >= 2, parts.allSatisfy({ !$0.isEmpty && $0 != "." && $0 != ".." }) else {
            return false
        }
        return parts[0] == "Documents" ||
            (parts.count >= 3 && parts[0] == "Library" && parts[1] == "Preferences")
    }

    private static func unchanged(_ first: stat, _ second: stat) -> Bool {
        first.st_dev == second.st_dev && first.st_ino == second.st_ino &&
            first.st_size == second.st_size &&
            first.st_mtimespec.tv_sec == second.st_mtimespec.tv_sec &&
            first.st_mtimespec.tv_nsec == second.st_mtimespec.tv_nsec &&
            first.st_ctimespec.tv_sec == second.st_ctimespec.tv_sec &&
            first.st_ctimespec.tv_nsec == second.st_ctimespec.tv_nsec
    }

    /// Reads through a pinned regular-file descriptor. O_NOFOLLOW is applied
    /// when opening the leaf; fstat before/after rejects concurrent changes.
    private static func readPinnedFile(_ fd: Int32, limit: Int64) throws -> Data {
        var before = stat()
        guard fstat(fd, &before) == 0, (before.st_mode & S_IFMT) == S_IFREG,
              before.st_nlink == 1,
              before.st_size >= 0, before.st_size <= limit else {
            throw AppDataBackupError.invalid(L("An app file is not a bounded regular file."))
        }
        var bytes = Data(count: Int(before.st_size))
        try bytes.withUnsafeMutableBytes { raw in
            guard let base = raw.baseAddress else { return }
            var offset = 0
            while offset < raw.count {
                let amount = pread(fd, base.advanced(by: offset), raw.count - offset,
                                   off_t(offset))
                guard amount > 0 else {
                    throw AppDataBackupError.io(L("Could not read an app file completely."))
                }
                offset += amount
            }
        }
        var after = stat()
        guard fstat(fd, &after) == 0, unchanged(before, after) else {
            throw AppDataBackupError.invalid(L("The app changed files while they were being backed up. Close it and retry."))
        }
        return bytes
    }

    /// Walks every parent below a pinned container with openat and O_NOFOLLOW.
    /// The caller owns the returned descriptor and must close it.
    private static func openPinnedParent(_ container: PinnedContainer,
                                         relative: String) throws -> Int32 {
        guard allowed(relative) else {
            throw AppDataBackupError.invalid(L("An app data path was rejected."))
        }
        var current = dup(container.fd)
        guard current >= 0 else { throw AppDataBackupError.io(L("Could not open the app data folder.")) }
        do {
            for component in relative.split(separator: "/").dropLast() {
                let next = openat(current, String(component),
                                  O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
                guard next >= 0 else {
                    throw AppDataBackupError.invalid(L("An app data folder changed or contains a link."))
                }
                _ = close(current)
                current = next
            }
            return current
        } catch {
            _ = close(current)
            throw error
        }
    }

    private static func readFromContainer(_ container: PinnedContainer,
                                          relative: String) throws -> (Data, stat) {
        let parent = try openPinnedParent(container, relative: relative)
        defer { _ = close(parent) }
        guard let leaf = relative.split(separator: "/").last else {
            throw AppDataBackupError.invalid(L("An app data path was rejected."))
        }
        let fd = openat(parent, String(leaf), O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        guard fd >= 0 else {
            throw AppDataBackupError.invalid(L("An app file changed or became a link."))
        }
        defer { _ = close(fd) }
        var info = stat()
        guard fstat(fd, &info) == 0, (info.st_mode & S_IFMT) == S_IFREG else {
            throw AppDataBackupError.invalid(L("An app file is not regular."))
        }
        return (try readPinnedFile(fd, limit: maxFileBytes), info)
    }

    private static func collect(from container: PinnedContainer, prefix: String,
                                into stage: URL, records: inout [FileRecord],
                                total: inout Int64, skipped: inout Int) throws {
        let source = container.path + "/" + prefix
        guard let sourceInfo = fileInfo(source) else { return }
        guard (sourceInfo.st_mode & S_IFMT) == S_IFDIR else {
            throw AppDataBackupError.invalid(L("An app data folder is not a directory."))
        }
        let pinnedDirectory = try openPinnedParent(container, relative: prefix + "/.probe")
        _ = close(pinnedDirectory)
        guard let enumerator = fm.enumerator(atPath: source) else {
            throw AppDataBackupError.io(L("Could not enumerate the app data folder."))
        }
        for case let child as String in enumerator {
            try Task.checkCancellation()
            let relative = prefix + "/" + child
            guard allowed(relative) else {
                throw AppDataBackupError.invalid(L("An app data path was rejected."))
            }
            let path = container.path + "/" + relative
            guard let before = fileInfo(path) else {
                throw AppDataBackupError.io(L("An app file disappeared during backup."))
            }
            switch before.st_mode & S_IFMT {
            case S_IFLNK:
                enumerator.skipDescendants()
                skipped += 1
            case S_IFDIR:
                let pinned = try openPinnedParent(container, relative: relative + "/.probe")
                _ = close(pinned)
                try fm.createDirectory(at: stage.appendingPathComponent(relative, isDirectory: true),
                                       withIntermediateDirectories: true)
            case S_IFREG:
                let (bytes, pinned) = try readFromContainer(container, relative: relative)
                guard pinned.st_ino == before.st_ino, pinned.st_dev == before.st_dev else {
                    throw AppDataBackupError.invalid(L("An app file changed while backup opened it."))
                }
                let size = Int64(pinned.st_size)
                guard size >= 0, size <= maxFileBytes,
                      size <= maxTotalBytes - total,
                      records.count < maxFiles else {
                    throw AppDataBackupError.invalid(L("This app exceeds the backup size or file limit."))
                }
                guard let after = fileInfo(path), unchanged(pinned, after),
                      Int64(bytes.count) == size else {
                    throw AppDataBackupError.invalid(L("The app changed files while they were being backed up. Close it and retry."))
                }
                let dest = stage.appendingPathComponent(relative)
                try fm.createDirectory(at: dest.deletingLastPathComponent(),
                                       withIntermediateDirectories: true)
                try bytes.write(to: dest, options: .atomic)
                guard let saved = try? Data(contentsOf: dest), saved == bytes else {
                    throw AppDataBackupError.io(L("The saved app backup did not match its source."))
                }
                records.append(FileRecord(path: relative, size: size, sha256: hash(bytes)))
                total += size
            default:
                enumerator.skipDescendants()
                skipped += 1
            }
        }
    }

    static func makeBackup(for target: AppDataTarget, allowEmpty: Bool = false) throws -> AppDataSnapshot {
        operationLock.lock(); defer { operationLock.unlock() }
        let source = try container(for: target)
        try ensureRoot()
        let appRoot = root.appendingPathComponent(target.bundleID, isDirectory: true)
        try fm.createDirectory(at: appRoot, withIntermediateDirectories: true)
        let id = UUID().uuidString
        let stage = appRoot.appendingPathComponent(".staging-" + id, isDirectory: true)
        let final = appRoot.appendingPathComponent(id, isDirectory: true)
        try fm.createDirectory(at: stage, withIntermediateDirectories: false)
        do {
            var files: [FileRecord] = []
            var total: Int64 = 0
            var skipped = 0
            try collect(from: source, prefix: "Documents", into: stage,
                        records: &files, total: &total, skipped: &skipped)
            try collect(from: source, prefix: "Library/Preferences", into: stage,
                        records: &files, total: &total, skipped: &skipped)
            guard allowEmpty || !files.isEmpty else {
                throw AppDataBackupError.invalid(L("This app has no readable Documents or preferences to back up."))
            }
            let manifest = Manifest(version: 1, bundleID: target.bundleID,
                                    createdAt: Date(), sourceOS: ProcessInfo.processInfo.operatingSystemVersionString,
                                    containerUUID: URL(fileURLWithPath: source.path).lastPathComponent,
                                    skippedLinks: skipped, files: files.sorted { $0.path < $1.path })
            try encoder().encode(manifest).write(to: stage.appendingPathComponent("manifest.json"),
                                                  options: .atomic)
            try syncSnapshot(stage, files: files)
            try fm.moveItem(at: stage, to: final)
            try syncPath(appRoot.path, directory: true)
            try syncPath(root.path, directory: true)
            return AppDataSnapshot(id: id, bundleID: target.bundleID,
                                   createdAt: manifest.createdAt, fileCount: files.count,
                                   bytes: total, skippedLinks: skipped)
        } catch {
            try? fm.removeItem(at: stage)
            try? fm.removeItem(at: final)
            throw error
        }
    }

    private static func folder(for bundleID: String, id: String) throws -> URL {
        guard validBundleID(bundleID), UUID(uuidString: id) != nil else {
            throw AppDataBackupError.invalid(L("The app backup identifier is invalid."))
        }
        return root.appendingPathComponent(bundleID, isDirectory: true)
            .appendingPathComponent(id, isDirectory: true)
    }

    private static func readRecord(_ record: FileRecord, in folder: URL) throws -> Data {
        guard record.size >= 0, record.size <= maxFileBytes,
              record.sha256.count == 64,
              record.sha256.unicodeScalars.allSatisfy({ CharacterSet(charactersIn: "0123456789abcdef").contains($0) }) else {
            throw AppDataBackupError.invalid(L("An app backup record is invalid."))
        }
        let pinned = try pinDirectory(folder.path)
        let (bytes, info) = try readFromContainer(pinned, relative: record.path)
        guard info.st_size == record.size else {
            throw AppDataBackupError.invalid(L("An app backup file is missing or changed."))
        }
        guard Int64(bytes.count) == record.size, hash(bytes) == record.sha256 else {
            throw AppDataBackupError.invalid(L("An app backup file failed its checksum."))
        }
        return bytes
    }

    private static func loadManifest(_ snapshot: AppDataSnapshot,
                                     verifyFiles: Bool) throws -> Manifest {
        let directory = try folder(for: snapshot.bundleID, id: snapshot.id)
        let pinned = try pinDirectory(directory.path)
        let fd = openat(pinned.fd, "manifest.json", O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        guard fd >= 0 else {
            throw AppDataBackupError.invalid(L("The app backup manifest is missing."))
        }
        defer { _ = close(fd) }
        let manifestBytes = try readPinnedFile(fd, limit: 2 * 1024 * 1024)
        guard !manifestBytes.isEmpty else {
            throw AppDataBackupError.invalid(L("The app backup manifest is empty."))
        }
        let manifest = try decoder().decode(Manifest.self,
                                            from: manifestBytes)
        guard manifest.version == 1, manifest.bundleID == snapshot.bundleID,
              UUID(uuidString: manifest.containerUUID) != nil,
              manifest.files.count <= maxFiles,
              manifest.files.allSatisfy({ allowed($0.path) }),
              Set(manifest.files.map(\.path)).count == manifest.files.count else {
            throw AppDataBackupError.invalid(L("The app backup manifest is invalid."))
        }
        var total: Int64 = 0
        for record in manifest.files {
            guard record.size >= 0, record.size <= maxFileBytes,
                  total <= maxTotalBytes - record.size else {
                throw AppDataBackupError.invalid(L("The app backup manifest is invalid."))
            }
            total += record.size
        }
        if verifyFiles {
            for record in manifest.files {
                try Task.checkCancellation()
                _ = try readRecord(record, in: directory)
            }
        }
        return manifest
    }

    static func snapshots(for target: AppDataTarget) -> [AppDataSnapshot] {
        operationLock.lock(); defer { operationLock.unlock() }
        guard validBundleID(target.bundleID) else { return [] }
        let appRoot = root.appendingPathComponent(target.bundleID, isDirectory: true)
        guard let names = try? fm.contentsOfDirectory(atPath: appRoot.path) else { return [] }
        return names.compactMap { id -> AppDataSnapshot? in
            guard UUID(uuidString: id) != nil else { return nil }
            let provisional = AppDataSnapshot(id: id, bundleID: target.bundleID,
                                              createdAt: .distantPast, fileCount: 0,
                                              bytes: 0, skippedLinks: 0)
            guard let manifest = try? loadManifest(provisional, verifyFiles: false) else { return nil }
            return AppDataSnapshot(id: id, bundleID: target.bundleID,
                                   createdAt: manifest.createdAt,
                                   fileCount: manifest.files.count,
                                   bytes: manifest.files.reduce(0) { $0 + $1.size },
                                   skippedLinks: manifest.skippedLinks)
        }.sorted { $0.createdAt > $1.createdAt }
    }

    /// An export is always a new ZIP in the app's temporary directory. The
    /// caller removes the containing directory after the share sheet closes.
    static func export(_ snapshot: AppDataSnapshot) throws -> URL {
        operationLock.lock(); defer { operationLock.unlock() }
        _ = try loadManifest(snapshot, verifyFiles: true)
        let directory = fm.temporaryDirectory.appendingPathComponent("SamaeAppDataExports")
            .appendingPathComponent(UUID().uuidString, isDirectory: true)
        try fm.createDirectory(at: directory, withIntermediateDirectories: true)
        let destination = directory.appendingPathComponent(snapshot.bundleID + "-" + snapshot.id + ".zip")
        do {
            try fm.zipItem(at: snapshot.folder, to: destination,
                           shouldKeepParent: true, compressionMethod: .deflate)
            return destination
        } catch {
            try? fm.removeItem(at: directory)
            throw error
        }
    }

    /// Existing-file-only, descriptor-pinned restore. This keeps the inode,
    /// owner, mode, protection class, xattrs and ACLs of the live app file.
    /// No pathname is followed after openat has pinned each parent and leaf.
    private static func writeVerified(_ bytes: Data,
                                      to container: PinnedContainer,
                                      relative: String,
                                      expected: FileRecord?,
                                      onWillMutate: (() throws -> Void)? = nil) throws {
        let parent = try openPinnedParent(container, relative: relative)
        defer { _ = close(parent) }
        guard let leaf = relative.split(separator: "/").last else {
            throw AppDataBackupError.invalid(L("An app data path was rejected."))
        }
        let fd = openat(parent, String(leaf), O_RDWR | O_NOFOLLOW | O_CLOEXEC)
        guard fd >= 0 else {
            throw AppDataBackupError.invalid(L("Restore requires the original app file to still exist."))
        }
        defer { _ = close(fd) }
        var before = stat()
        guard fstat(fd, &before) == 0, (before.st_mode & S_IFMT) == S_IFREG,
              before.st_nlink == 1, before.st_uid == getuid() else {
            throw AppDataBackupError.invalid(L("The destination app file is not a writable mobile-owned regular file."))
        }
        if let expected {
            let current = try readPinnedFile(fd, limit: maxFileBytes)
            guard before.st_size == expected.size, hash(current) == expected.sha256 else {
                throw AppDataBackupError.invalid(L("The app changed files after the safety backup. Close it and retry."))
            }
        }
        try onWillMutate?()
        try bytes.withUnsafeBytes { raw in
            guard let base = raw.baseAddress else { return }
            var offset = 0
            while offset < raw.count {
                let amount = pwrite(fd, base.advanced(by: offset), raw.count - offset,
                                    off_t(offset))
                guard amount > 0 else {
                    throw AppDataBackupError.io(L("Could not write an app file during restore."))
                }
                offset += amount
            }
        }
        guard ftruncate(fd, off_t(bytes.count)) == 0, fsync(fd) == 0 else {
            throw AppDataBackupError.io(L("Could not finish an app file restore."))
        }
        let readback = try readPinnedFile(fd, limit: maxFileBytes)
        var after = stat()
        guard readback == bytes, fstat(fd, &after) == 0,
              after.st_dev == before.st_dev, after.st_ino == before.st_ino,
              after.st_uid == before.st_uid, after.st_gid == before.st_gid,
              (after.st_mode & 0o7777) == (before.st_mode & 0o7777) else {
            throw AppDataBackupError.io(L("An app file did not match after restore."))
        }
    }

    private static func apply(records: [String: FileRecord], from snapshot: AppDataSnapshot,
                              paths: [String], container: PinnedContainer,
                              expectedCurrent: [String: FileRecord]? = nil,
                              respectCancellation: Bool = true,
                              onWillMutate: ((String) throws -> Void)? = nil) throws {
        for relative in paths {
            if respectCancellation { try Task.checkCancellation() }
            guard let record = records[relative] else {
                throw AppDataBackupError.invalid(L("Restore refuses a file absent from the safety backup."))
            }
            let bytes = try readRecord(record, in: snapshot.folder)
            try writeVerified(bytes, to: container, relative: relative,
                              expected: expectedCurrent?[relative],
                              onWillMutate: { try onWillMutate?(relative) })
        }
    }

    /// Only known before/after bytes may be undone automatically. An app may
    /// have edited a file after our restore began, or our pwrite may have
    /// stopped halfway. Both are ambiguous and leave the durable journal in
    /// place for an explicit, informed manual restore.
    private static func knownRecoveryPaths(_ paths: [String],
        safety: [String: FileRecord], installed: [String: FileRecord],
        container: PinnedContainer) throws -> [String] {
        var needed: [String] = []
        for path in paths {
            guard let before = safety[path], let after = installed[path] else {
                throw AppDataBackupError.invalid(L("The recovery journal names an unknown file."))
            }
            let (current, _) = try readFromContainer(container, relative: path)
            let digest = hash(current)
            if Int64(current.count) == before.size && digest == before.sha256 { continue }
            if Int64(current.count) == after.size && digest == after.sha256 {
                needed.append(path)
            } else {
                throw AppDataBackupError.invalid(L("An app file differs from both saved states. No automatic recovery was performed; inspect the safety backup before restoring manually."))
            }
        }
        return needed
    }

    static var hasPendingRestore: Bool { fm.fileExists(atPath: journalURL.path) }

    /// Installs only the files present in the selected snapshot. It never
    /// deletes unrelated app data. A full safety snapshot is made first and
    /// retained as another backup even after success.
    @discardableResult
    static func restore(_ snapshot: AppDataSnapshot,
                        for target: AppDataTarget) throws -> AppDataSnapshot {
        operationLock.lock(); defer { operationLock.unlock() }
        guard !hasPendingRestore else {
            throw AppDataBackupError.invalid(L("Recover the interrupted app restore first."))
        }
        guard snapshot.bundleID == target.bundleID else {
            throw AppDataBackupError.invalid(L("This backup belongs to another app."))
        }
        let targetManifest = try loadManifest(snapshot, verifyFiles: true)
        guard !targetManifest.files.isEmpty else {
            throw AppDataBackupError.invalid(L("An empty app backup cannot be restored."))
        }
        guard targetManifest.sourceOS == ProcessInfo.processInfo.operatingSystemVersionString else {
            throw AppDataBackupError.invalid(L("This app backup was made on another iOS build."))
        }
        let destination = try container(for: target, requireIndependentQuery: true)
        let safety = try makeBackup(for: target, allowEmpty: true)
        let safetyManifest = try loadManifest(safety, verifyFiles: true)
        guard safetyManifest.containerUUID == URL(fileURLWithPath: destination.path).lastPathComponent else {
            throw AppDataBackupError.invalid(L("The app was reinstalled while its safety backup was being made."))
        }
        let files = targetManifest.files.map(\.path)
        let targetRecords = Dictionary(uniqueKeysWithValues: targetManifest.files.map { ($0.path, $0) })
        let safetyRecords = Dictionary(uniqueKeysWithValues: safetyManifest.files.map { ($0.path, $0) })
        guard files.allSatisfy({ safetyRecords[$0] != nil }) else {
            throw AppDataBackupError.invalid(L("Restore only replaces files that still exist in the app. No data was changed."))
        }
        let containerUUID = URL(fileURLWithPath: destination.path).lastPathComponent
        func writeJournal(_ paths: [String]) throws {
            let journal = RestoreJournal(bundleID: target.bundleID,
                                         containerUUID: containerUUID,
                                         backupID: snapshot.id, safetyID: safety.id,
                                         paths: paths)
            try persistJournal(journal)
        }
        try writeJournal([])
        var touched: [String] = []
        var mutationFailure: Error?
        do {
            try apply(records: targetRecords, from: snapshot, paths: files,
                      container: destination, expectedCurrent: safetyRecords,
                      onWillMutate: { relative in
                          let next = touched + [relative]
                          try writeJournal(next)
                          touched = next
                      })
        } catch {
            mutationFailure = error
        }
        if let mutationFailure {
            do {
                let known = try knownRecoveryPaths(touched,
                    safety: safetyRecords, installed: targetRecords,
                    container: destination)
                try apply(records: safetyRecords, from: safety, paths: known,
                          container: destination, expectedCurrent: targetRecords,
                          respectCancellation: false)
            } catch {
                throw AppDataBackupError.io(L("Restore failed and automatic rollback could not safely finish. The safety backup and recovery journal remain: ")
                    + mutationFailure.localizedDescription + " (" + error.localizedDescription + ")")
            }
            do {
                try clearJournal()
            } catch {
                throw AppDataBackupError.io(L("Safety bytes were restored, but the recovery journal could not be durably removed. No further writes were attempted: ")
                    + error.localizedDescription)
            }
            throw AppDataBackupError.io(L("Restore failed and the safety backup was put back: ")
                + mutationFailure.localizedDescription)
        }
        // A journal deletion failure is a finalization error, not a mutation
        // failure. Never enter rollback after unlink has possibly succeeded.
        do {
            try clearJournal()
        } catch {
            throw AppDataBackupError.io(L("The restored files were verified, but journal cleanup was not durable. No rollback was attempted: ")
                + error.localizedDescription)
        }
        return safety
    }

    /// After an interrupted restore, reapply the automatic safety snapshot
    /// only to paths named by its journal. Refuse when the app was reinstalled
    /// into a different container UUID.
    static func recoverPending() throws -> String {
        operationLock.lock(); defer { operationLock.unlock() }
        guard hasPendingRestore else { return L("No interrupted app restore is pending.") }
        let journal = try decoder().decode(RestoreJournal.self, from: Data(contentsOf: journalURL))
        guard validBundleID(journal.bundleID), UUID(uuidString: journal.containerUUID) != nil,
              UUID(uuidString: journal.backupID) != nil,
              UUID(uuidString: journal.safetyID) != nil,
              journal.paths.count <= maxFiles,
              journal.paths.allSatisfy(allowed), Set(journal.paths).count == journal.paths.count else {
            throw AppDataBackupError.invalid(L("The interrupted restore journal is invalid."))
        }
        let target = AppDataTarget(bundleID: journal.bundleID, name: journal.bundleID)
        let destination = try container(for: target, requireIndependentQuery: true)
        guard URL(fileURLWithPath: destination.path).lastPathComponent == journal.containerUUID else {
            throw AppDataBackupError.invalid(L("The app container changed since the interrupted restore."))
        }
        if journal.paths.isEmpty {
            try clearJournal()
            return L("The interrupted restore had not changed any app file.")
        }
        let safety = AppDataSnapshot(id: journal.safetyID, bundleID: journal.bundleID,
                                     createdAt: .distantPast, fileCount: 0, bytes: 0, skippedLinks: 0)
        let manifest = try loadManifest(safety, verifyFiles: true)
        guard manifest.sourceOS == ProcessInfo.processInfo.operatingSystemVersionString else {
            throw AppDataBackupError.invalid(L("The iOS build changed since the interrupted restore."))
        }
        let targetSnapshot = AppDataSnapshot(id: journal.backupID,
            bundleID: journal.bundleID, createdAt: .distantPast,
            fileCount: 0, bytes: 0, skippedLinks: 0)
        let targetManifest = try loadManifest(targetSnapshot, verifyFiles: true)
        guard targetManifest.sourceOS == manifest.sourceOS else {
            throw AppDataBackupError.invalid(L("The restore backups belong to different iOS builds."))
        }
        let records = Dictionary(uniqueKeysWithValues: manifest.files.map { ($0.path, $0) })
        let targetRecords = Dictionary(uniqueKeysWithValues: targetManifest.files.map { ($0.path, $0) })
        let needsRecovery = try knownRecoveryPaths(journal.paths,
            safety: records, installed: targetRecords, container: destination)
        try apply(records: records, from: safety, paths: needsRecovery,
                  container: destination, expectedCurrent: targetRecords,
                  respectCancellation: false)
        try clearJournal()
        return L("The safety backup was restored. Keep the affected app closed until you have checked its data.")
    }

    /// Moves an unresolved journal aside without touching app data. This is
    /// useful after the target app was removed/reinstalled and its old UUID
    /// cannot safely be recovered. The safety snapshot remains protected.
    static func archivePending() throws -> String {
        operationLock.lock(); defer { operationLock.unlock() }
        guard hasPendingRestore else { return L("No interrupted app restore is pending.") }
        try fm.createDirectory(at: unresolvedRoot, withIntermediateDirectories: true)
        let destination = unresolvedRoot.appendingPathComponent(UUID().uuidString + ".json")
        try fm.moveItem(at: journalURL, to: destination)
        try syncPath(destination.path, directory: false)
        try syncPath(unresolvedRoot.path, directory: true)
        try syncPath(root.path, directory: true)
        return L("The unresolved restore record was archived. No app data was changed; its safety backup remains available.")
    }

    private static func protectedByUnresolvedJournal(_ snapshot: AppDataSnapshot) -> Bool {
        guard let names = try? fm.contentsOfDirectory(atPath: unresolvedRoot.path) else { return false }
        for name in names where name.hasSuffix(".json") {
            let path = unresolvedRoot.appendingPathComponent(name)
            if let bytes = try? Data(contentsOf: path),
               let journal = try? decoder().decode(RestoreJournal.self, from: bytes),
               journal.bundleID == snapshot.bundleID,
               journal.safetyID == snapshot.id { return true }
        }
        return false
    }

    static func delete(_ snapshot: AppDataSnapshot) throws {
        operationLock.lock(); defer { operationLock.unlock() }
        if hasPendingRestore {
            let journal = try decoder().decode(RestoreJournal.self, from: Data(contentsOf: journalURL))
            if journal.bundleID == snapshot.bundleID && journal.safetyID == snapshot.id {
                throw AppDataBackupError.invalid(L("This backup is needed to recover an interrupted restore."))
            }
        }
        if protectedByUnresolvedJournal(snapshot) {
            throw AppDataBackupError.invalid(L("This safety backup belongs to an archived unresolved restore."))
        }
        let directory = try folder(for: snapshot.bundleID, id: snapshot.id)
        _ = try loadManifest(snapshot, verifyFiles: false)
        try fm.removeItem(at: directory)
    }
}
