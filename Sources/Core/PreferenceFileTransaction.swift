// SPDX-License-Identifier: GPL-3.0-only
// Atomic replacement of one mobile-owned preferences plist. The caller must
// flush cfprefsd before and after this transaction.
import Darwin
import Foundation

@_silgen_name("fclonefileat")
private func preferenceFclonefileat(_ sourceFD: Int32, _ destinationDirectoryFD: Int32,
                                    _ destinationName: UnsafePointer<CChar>,
                                    _ flags: UInt32) -> Int32

enum PreferenceFileTransaction {
    private static let maximumBytes = 16 * 1024 * 1024

    enum Checkpoint {
        case temporaryCreated
        case beforeRename
        case beforeReadback
    }

    enum Failure: LocalizedError {
        case invalid(String)
        case changed(String)
        case io(String, Int32)

        var errorDescription: String? {
            switch self {
            case .invalid(let message), .changed(let message): return message
            case .io(let operation, let code):
                return "\(operation) failed (errno \(code))."
            }
        }
    }

    /// `prepare` receives the pinned file's bytes (or nil if absent). It may
    /// save the original per-key values before returning a complete new plist.
    /// A failed prepare never changes the live file.
    static func replace(in directory: URL, fileName: String,
                        expectedOwnerUID: uid_t = 501,
                        onCommit: (() -> Void)? = nil,
                        checkpoint: ((Checkpoint) throws -> Void)? = nil,
                        prepare: (Data?) throws -> Data) throws {
        guard !fileName.isEmpty, fileName != ".", fileName != "..",
              !fileName.contains("/"), !fileName.contains("\0") else {
            throw Failure.invalid("Invalid preference file name.")
        }
        let directoryFD = open(directory.path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        guard directoryFD >= 0 else { throw Failure.io("Open preferences directory", errno) }
        defer { _ = close(directoryFD) }
        var directoryInfo = stat()
        guard fstat(directoryFD, &directoryInfo) == 0,
              (directoryInfo.st_mode & S_IFMT) == S_IFDIR,
              directoryInfo.st_uid == expectedOwnerUID else {
            throw Failure.invalid("Preferences directory is not mobile-owned.")
        }

        let originalFD = fileName.withCString {
            openat(directoryFD, $0, O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        }
        let originalMissing = originalFD < 0 && errno == ENOENT
        guard originalFD >= 0 || originalMissing else {
            throw Failure.io("Open preference file", errno)
        }
        defer { if originalFD >= 0 { _ = close(originalFD) } }
        var originalLocked = false
        defer { if originalLocked { _ = flock(originalFD, LOCK_UN) } }
        var originalInfo = stat()
        var originalData: Data? = nil
        if originalFD >= 0 {
            guard flock(originalFD, LOCK_EX | LOCK_NB) == 0 else {
                throw Failure.io("Lock preference file", errno)
            }
            originalLocked = true
            originalData = try readRegular(originalFD, info: &originalInfo)
            guard originalInfo.st_uid == expectedOwnerUID, originalInfo.st_nlink == 1,
                  (originalInfo.st_mode & 0o222) != 0 else {
                throw Failure.invalid("Preference file owner, links or mode are unsafe.")
            }
        }

        let replacement = try prepare(originalData)
        guard !replacement.isEmpty, replacement.count <= maximumBytes else {
            throw Failure.invalid("Encoded preference plist is empty or too large.")
        }
        let temporaryName = ".\(fileName).samae-\(UUID().uuidString).tmp"
        var temporaryCreated = false
        defer {
            if temporaryCreated {
                temporaryName.withCString { _ = unlinkat(directoryFD, $0, 0) }
            }
        }

        if originalFD >= 0 {
            let result = temporaryName.withCString {
                preferenceFclonefileat(originalFD, directoryFD, $0, 0)
            }
            guard result == 0 else { throw Failure.io("Clone preference metadata", errno) }
            temporaryCreated = true
        } else {
            let created = temporaryName.withCString {
                openat(directoryFD, $0,
                       O_RDWR | O_CREAT | O_EXCL | O_NOFOLLOW | O_CLOEXEC, 0o600)
            }
            guard created >= 0 else { throw Failure.io("Create temporary preference", errno) }
            temporaryCreated = true
            _ = close(created)
        }
        let temporaryFD = temporaryName.withCString {
            openat(directoryFD, $0, O_RDWR | O_NOFOLLOW | O_CLOEXEC)
        }
        guard temporaryFD >= 0 else { throw Failure.io("Open temporary preference", errno) }
        defer { _ = close(temporaryFD) }
        try checkpoint?(.temporaryCreated)
        var temporaryInfo = stat()
        guard fstat(temporaryFD, &temporaryInfo) == 0,
              (temporaryInfo.st_mode & S_IFMT) == S_IFREG,
              temporaryInfo.st_nlink == 1,
              temporaryInfo.st_dev == directoryInfo.st_dev,
              temporaryInfo.st_uid == expectedOwnerUID,
              (temporaryInfo.st_mode & 0o7777) ==
                (originalFD >= 0 ? (originalInfo.st_mode & 0o7777) : 0o600),
              originalFD < 0 || (temporaryInfo.st_gid == originalInfo.st_gid &&
                                 temporaryInfo.st_flags == originalInfo.st_flags) else {
            throw Failure.invalid("Temporary preference metadata differs from the original.")
        }
        guard ftruncate(temporaryFD, 0) == 0 else {
            throw Failure.io("Truncate temporary preference", errno)
        }
        try replacement.withUnsafeBytes { bytes in
            guard let base = bytes.baseAddress else {
                throw Failure.invalid("Encoded preference plist is empty.")
            }
            var written = 0
            while written < bytes.count {
                let count = pwrite(temporaryFD, base.advanced(by: written),
                                   bytes.count - written, off_t(written))
                guard count > 0 else { throw Failure.io("Write temporary preference", errno) }
                written += count
            }
        }
        guard fsync(temporaryFD) == 0 else { throw Failure.io("Sync temporary preference", errno) }
        var writtenInfo = stat()
        guard try readRegular(temporaryFD, info: &writtenInfo) == replacement,
              writtenInfo.st_dev == temporaryInfo.st_dev,
              writtenInfo.st_ino == temporaryInfo.st_ino,
              writtenInfo.st_uid == temporaryInfo.st_uid,
              writtenInfo.st_gid == temporaryInfo.st_gid,
              writtenInfo.st_flags == temporaryInfo.st_flags,
              (writtenInfo.st_mode & 0o7777) == (temporaryInfo.st_mode & 0o7777) else {
            throw Failure.invalid("Temporary preference failed readback or metadata check.")
        }

        // Check the path and content again immediately before replacement.
        // A non-cooperating writer can still race after this check; there is
        // no compare-and-swap rename for a preference plist.
        var namedInfo = stat()
        let named = fileName.withCString {
            fstatat(directoryFD, $0, &namedInfo, AT_SYMLINK_NOFOLLOW)
        }
        if originalFD >= 0 {
            var currentInfo = stat()
            guard named == 0, fstat(originalFD, &currentInfo) == 0,
                  namedInfo.st_dev == originalInfo.st_dev,
                  namedInfo.st_ino == originalInfo.st_ino,
                  currentInfo.st_dev == originalInfo.st_dev,
                  currentInfo.st_ino == originalInfo.st_ino,
                  currentInfo.st_uid == originalInfo.st_uid,
                  currentInfo.st_gid == originalInfo.st_gid,
                  (currentInfo.st_mode & 0o7777) == (originalInfo.st_mode & 0o7777),
                  currentInfo.st_flags == originalInfo.st_flags,
                  try readRegular(originalFD, info: &currentInfo) == originalData else {
                throw Failure.changed("Preference file changed before replacement.")
            }
        } else {
            guard named < 0 && errno == ENOENT else {
                throw Failure.changed("Preference file appeared before replacement.")
            }
        }
        guard fsync(directoryFD) == 0 else { throw Failure.io("Sync temporary directory entry", errno) }
        try checkpoint?(.beforeRename)
        let renamed = temporaryName.withCString { temporary in
            fileName.withCString { target in
                renameatx_np(directoryFD, temporary, directoryFD, target,
                             originalFD >= 0 ? UInt32(RENAME_SWAP) : UInt32(RENAME_EXCL))
            }
        }
        guard renamed == 0 else { throw Failure.io("Atomically exchange preference", errno) }
        // After SWAP the temporary pathname holds the displaced original.
        // Keep it on every uncertain post-commit error; a concurrent writer's
        // changes must never be unlinked by our cleanup defer.
        temporaryCreated = false
        onCommit?()
        let recovery = originalFD >= 0
            ? "live preference changed; displaced file retained at \(temporaryName); manual recovery needed"
            : "new preference may be live; manual verification needed"
        if originalFD >= 0 {
            let displacedFD = temporaryName.withCString {
                openat(directoryFD, $0, O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
            }
            guard displacedFD >= 0 else {
                throw Failure.changed("Displaced preference could not be inspected; \(recovery).")
            }
            defer { _ = close(displacedFD) }
            var displacedInfo = stat()
            let displacedData: Data
            do {
                displacedData = try readRegular(displacedFD, info: &displacedInfo)
            } catch {
                throw Failure.changed("Displaced preference read failed; \(recovery).")
            }
            guard displacedData == originalData,
                  displacedInfo.st_dev == originalInfo.st_dev,
                  displacedInfo.st_ino == originalInfo.st_ino,
                  displacedInfo.st_uid == originalInfo.st_uid,
                  displacedInfo.st_gid == originalInfo.st_gid,
                  displacedInfo.st_flags == originalInfo.st_flags,
                  (displacedInfo.st_mode & 0o7777) == (originalInfo.st_mode & 0o7777) else {
                throw Failure.changed("Preference changed during atomic exchange; \(recovery).")
            }
        }
        guard fsync(directoryFD) == 0 else {
            throw Failure.io("Sync replaced preference directory; \(recovery)", errno)
        }
        try checkpoint?(.beforeReadback)
        let liveFD = fileName.withCString {
            openat(directoryFD, $0, O_RDONLY | O_NOFOLLOW | O_CLOEXEC)
        }
        guard liveFD >= 0 else { throw Failure.io("Open replaced preference; \(recovery)", errno) }
        defer { _ = close(liveFD) }
        var liveInfo = stat()
        let liveData: Data
        do {
            liveData = try readRegular(liveFD, info: &liveInfo)
        } catch {
            throw Failure.changed("Replaced preference could not be read; \(recovery).")
        }
        guard liveData == replacement,
              liveInfo.st_dev == temporaryInfo.st_dev,
              liveInfo.st_ino == temporaryInfo.st_ino,
              liveInfo.st_uid == temporaryInfo.st_uid,
              liveInfo.st_gid == temporaryInfo.st_gid,
              liveInfo.st_flags == temporaryInfo.st_flags,
              (liveInfo.st_mode & 0o7777) == (temporaryInfo.st_mode & 0o7777) else {
            throw Failure.changed("Replaced preference failed readback; \(recovery).")
        }
        if originalFD >= 0 {
            guard temporaryName.withCString({ unlinkat(directoryFD, $0, 0) }) == 0 else {
                throw Failure.io("Remove displaced preference; \(recovery)", errno)
            }
            guard fsync(directoryFD) == 0 else {
                throw Failure.io("Sync displaced preference removal; live file changed, verify manually", errno)
            }
        }
    }

    private static func readRegular(_ fd: Int32, info: inout stat) throws -> Data {
        guard fstat(fd, &info) == 0 else { throw Failure.io("Inspect preference file", errno) }
        guard (info.st_mode & S_IFMT) == S_IFREG, info.st_size >= 0,
              info.st_size <= maximumBytes else {
            throw Failure.invalid("Preference file is not a bounded regular file.")
        }
        var data = Data(count: Int(info.st_size))
        try data.withUnsafeMutableBytes { bytes in
            guard let base = bytes.baseAddress else { return }
            var received = 0
            while received < bytes.count {
                let count = pread(fd, base.advanced(by: received),
                                  bytes.count - received, off_t(received))
                guard count > 0 else { throw Failure.io("Read preference file", errno) }
                received += count
            }
        }
        return data
    }
}
