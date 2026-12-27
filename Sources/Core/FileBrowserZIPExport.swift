// SPDX-License-Identifier: GPL-3.0-only
//
// Bounded read-only ZIP export. Source trees are traversed by directory file
// descriptors with O_NOFOLLOW; only regular files and directories are copied
// into a private staging folder. ZIPFoundation sees that private copy only.

import Darwin
import Foundation
import ZIPFoundation

final class FileBrowserZIPExport: Identifiable, @unchecked Sendable {
    let id: UUID
    let url: URL
    let sourcePath: String
    let files: Int
    let skippedLinks: Int
    private let privateDirectory: URL

    init(id: UUID, url: URL, sourcePath: String, files: Int,
         skippedLinks: Int, privateDirectory: URL) {
        self.id = id
        self.url = url
        self.sourcePath = sourcePath
        self.files = files
        self.skippedLinks = skippedLinks
        self.privateDirectory = privateDirectory
    }

    func cleanUp() { try? FileManager.default.removeItem(at: privateDirectory) }
    deinit { cleanUp() }
}

enum FileBrowserZIPExporter {
    static let maximumFileBytes: Int64 = 64 * 1024 * 1024
    static let maximumEntries = 4_000
    static let maximumDepth = 24

    /// Cleanup for a previous process that ended before the share sheet could
    /// release its private export. Never touches other temporary directories.
    static func cleanupStaleExports() {
        let temporary = FileManager.default.temporaryDirectory
        guard let names = try? FileManager.default.contentsOfDirectory(
            atPath: temporary.path) else { return }
        let prefix = "SamaeBrowserExport-"
        let cutoff = Date().timeIntervalSince1970 - 24 * 60 * 60
        for name in names where name.hasPrefix(prefix) {
            guard UUID(uuidString: String(name.dropFirst(prefix.count))) != nil else { continue }
            let path = temporary.appendingPathComponent(name).path
            var info = stat()
            guard path.withCString({ lstat($0, &info) }) == 0,
                  info.st_mode & mode_t(S_IFMT) == mode_t(S_IFDIR),
                  TimeInterval(info.st_mtimespec.tv_sec) < cutoff else { continue }
            try? FileManager.default.removeItem(atPath: path)
        }
    }

    private struct ExportError: LocalizedError {
        let detail: String
        var errorDescription: String? { detail }
    }

    private final class Budget {
        var entries = 0
        var files = 0
        var bytes: Int64 = 0
        var skippedLinks = 0
    }

    private static func sameFile(_ a: stat, _ b: stat) -> Bool {
        a.st_dev == b.st_dev && a.st_ino == b.st_ino &&
        a.st_size == b.st_size &&
        a.st_mtimespec.tv_sec == b.st_mtimespec.tv_sec &&
        a.st_mtimespec.tv_nsec == b.st_mtimespec.tv_nsec &&
        a.st_ctimespec.tv_sec == b.st_ctimespec.tv_sec &&
        a.st_ctimespec.tv_nsec == b.st_ctimespec.tv_nsec
    }

    /// Pins each parent from the filesystem root. O_NOFOLLOW on the leaf alone
    /// would not protect a path whose parent is swapped for a symlink.
    private static func openPinnedSource(_ path: String) throws -> (Int32, stat) {
        let parts = path.split(separator: "/").map(String.init)
        guard !parts.isEmpty, parts.count <= 64,
              parts.allSatisfy({ !$0.isEmpty && $0 != "." && $0 != ".." &&
                  !$0.unicodeScalars.contains(where: { $0.value < 0x20 || $0.value == 0x7f }) })
        else { throw ExportError(detail: "The selected path is not a safe file path.") }
        var parent = open("/", O_RDONLY | O_DIRECTORY | O_CLOEXEC)
        guard parent >= 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }
        defer { close(parent) }
        for component in parts.dropLast() {
            let next = component.withCString {
                openat(parent, $0, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
            }
            guard next >= 0 else {
                throw ExportError(detail: "A parent folder is unavailable or is a symbolic link.")
            }
            close(parent)
            parent = next
        }
        let leaf = parts[parts.count - 1]
        var before = stat()
        guard leaf.withCString({ fstatat(parent, $0, &before, AT_SYMLINK_NOFOLLOW) }) == 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }
        let kind = before.st_mode & mode_t(S_IFMT)
        guard kind == mode_t(S_IFREG) || kind == mode_t(S_IFDIR) else {
            throw ExportError(detail: "Only regular files and folders can be exported; symbolic links are not followed.")
        }
        let flags = O_RDONLY | O_NOFOLLOW | O_CLOEXEC |
            (kind == mode_t(S_IFDIR) ? O_DIRECTORY : 0)
        let source = leaf.withCString { openat(parent, $0, flags) }
        guard source >= 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }
        var opened = stat()
        guard fstat(source, &opened) == 0, sameFile(before, opened) else {
            close(source)
            throw ExportError(detail: "The selected path changed before export.")
        }
        return (source, opened)
    }

    private static func name(_ item: UnsafeMutablePointer<dirent>) -> String {
        withUnsafePointer(to: item.pointee.d_name) { tuplePointer in
            tuplePointer.withMemoryRebound(to: CChar.self,
                capacity: MemoryLayout.size(ofValue: item.pointee.d_name)) {
                String(cString: $0)
            }
        }
    }

    private static func copyFile(from source: Int32, expected: stat,
                                 to destination: URL, budget: Budget) async throws {
        try Task.checkCancellation()
        guard expected.st_size >= 0,
              expected.st_size <= maximumFileBytes - budget.bytes else {
            throw ExportError(detail: "ZIP export exceeds the 64 MB source-data limit.")
        }
        let path = destination.path
        let output = path.withCString {
            open($0, O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW, 0o600)
        }
        guard output >= 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }
        defer { close(output) }
        var remaining = Int(expected.st_size)
        var buffer = [UInt8](repeating: 0, count: 64 * 1024)
        while remaining > 0 {
            try Task.checkCancellation()
            let count = buffer.withUnsafeMutableBytes { raw in
                Darwin.read(source, raw.baseAddress, min(raw.count, remaining))
            }
            if count < 0 && errno == EINTR { continue }
            guard count > 0 else {
                throw ExportError(detail: "A source file changed while it was copied.")
            }
            var offset = 0
            while offset < count {
                let written = buffer.withUnsafeBytes { raw in
                    Darwin.write(output, raw.baseAddress?.advanced(by: offset),
                                 count - offset)
                }
                if written < 0 && errno == EINTR { continue }
                guard written > 0 else {
                    throw ExportError(detail: "Could not finish the private export copy.")
                }
                offset += written
            }
            remaining -= count
        }
        var after = stat(), copied = stat()
        guard fstat(source, &after) == 0, sameFile(expected, after),
              fsync(output) == 0, fstat(output, &copied) == 0,
              copied.st_size == expected.st_size else {
            throw ExportError(detail: "A source file changed during export; no ZIP was shared.")
        }
        budget.files += 1
        budget.bytes += expected.st_size
    }

    private static func copyDirectory(from source: Int32, to destination: URL,
                                      depth: Int, budget: Budget) async throws {
        guard depth <= maximumDepth else {
            throw ExportError(detail: "ZIP export exceeds the 24-level directory limit.")
        }
        let scanFD = dup(source)
        guard scanFD >= 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }
        guard let directory = fdopendir(scanFD) else {
            let code = errno
            close(scanFD)
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(code))
        }
        defer { closedir(directory) }

        while true {
            try Task.checkCancellation()
            errno = 0
            guard let item = readdir(directory) else {
                if errno != 0 {
                    throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
                }
                break
            }
            let entryName = name(item)
            if entryName == "." || entryName == ".." { continue }
            budget.entries += 1
            guard budget.entries <= maximumEntries else {
                throw ExportError(detail: "ZIP export exceeds the 4,000-entry limit.")
            }
            var info = stat()
            guard entryName.withCString({
                fstatat(source, $0, &info, AT_SYMLINK_NOFOLLOW)
            }) == 0 else {
                throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
            }
            let kind = info.st_mode & mode_t(S_IFMT)
            if kind == mode_t(S_IFLNK) {
                budget.skippedLinks += 1
                continue
            }
            let target = destination.appendingPathComponent(entryName)
            if kind == mode_t(S_IFDIR) {
                let child = entryName.withCString {
                    openat(source, $0, O_RDONLY | O_DIRECTORY | O_NOFOLLOW)
                }
                guard child >= 0 else {
                    throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
                }
                defer { close(child) }
                var opened = stat()
                guard fstat(child, &opened) == 0,
                      opened.st_dev == info.st_dev,
                      opened.st_ino == info.st_ino else {
                    throw ExportError(detail: "A source folder changed during export.")
                }
                try FileManager.default.createDirectory(at: target,
                    withIntermediateDirectories: false)
                try await copyDirectory(from: child, to: target,
                                        depth: depth + 1, budget: budget)
            } else if kind == mode_t(S_IFREG) {
                let file = entryName.withCString {
                    openat(source, $0, O_RDONLY | O_NOFOLLOW)
                }
                guard file >= 0 else {
                    throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
                }
                defer { close(file) }
                var opened = stat()
                guard fstat(file, &opened) == 0, sameFile(info, opened) else {
                    throw ExportError(detail: "A source file changed before export.")
                }
                try await copyFile(from: file, expected: opened,
                                   to: target, budget: budget)
            }
        }
    }

    static func makeArchive(of sourcePath: String) async throws -> FileBrowserZIPExport {
        guard sourcePath.hasPrefix("/"), sourcePath.utf8.count <= 4_096,
              !sourcePath.contains("\0"),
              sourcePath != "/" else {
            throw ExportError(detail: "Choose one file or a smaller folder to export.")
        }
        try Hotd0g.grant((sourcePath as NSString).deletingLastPathComponent)
        let (source, opened) = try openPinnedSource(sourcePath)
        defer { close(source) }
        let kind = opened.st_mode & mode_t(S_IFMT)

        let id = UUID()
        let privateDirectory = FileManager.default.temporaryDirectory
            .appendingPathComponent("SamaeBrowserExport-\(id.uuidString)",
                                    isDirectory: true)
        try FileManager.default.createDirectory(at: privateDirectory,
            withIntermediateDirectories: false,
            attributes: [.posixPermissions: 0o700])
        var keep = false
        defer { if !keep { try? FileManager.default.removeItem(at: privateDirectory) } }
        let stage = privateDirectory.appendingPathComponent("Stage", isDirectory: true)
        try FileManager.default.createDirectory(at: stage,
            withIntermediateDirectories: false)
        let rawName = (sourcePath as NSString).lastPathComponent
        guard !rawName.isEmpty, rawName != ".", rawName != "..", rawName != "/" else {
            throw ExportError(detail: "The selected path has no exportable name.")
        }
        let staged = stage.appendingPathComponent(rawName)
        let budget = Budget()
        if kind == mode_t(S_IFDIR) {
            try FileManager.default.createDirectory(at: staged,
                withIntermediateDirectories: false)
            try await copyDirectory(from: source, to: staged,
                                    depth: 0, budget: budget)
        } else {
            budget.entries = 1
            try await copyFile(from: source, expected: opened,
                               to: staged, budget: budget)
        }
        try Task.checkCancellation()
        let archive = privateDirectory.appendingPathComponent("Export.zip")
        try FileManager.default.zipItem(at: staged, to: archive,
            shouldKeepParent: true, compressionMethod: .deflate)
        try Task.checkCancellation()
        try FileManager.default.removeItem(at: stage)
        var archiveInfo = stat()
        guard archive.path.withCString({ lstat($0, &archiveInfo) }) == 0,
              archiveInfo.st_mode & mode_t(S_IFMT) == mode_t(S_IFREG),
              archiveInfo.st_size <= maximumFileBytes + 4 * 1024 * 1024 else {
            throw ExportError(detail: "The generated ZIP exceeded its size limit.")
        }
        keep = true
        return FileBrowserZIPExport(id: id, url: archive,
            sourcePath: sourcePath, files: budget.files,
            skippedLinks: budget.skippedLinks,
            privateDirectory: privateDirectory)
    }
}
