// SPDX-License-Identifier: GPL-3.0-only
//
// Read-only logical-size scan for the file browser. A file can share APFS
// blocks with another path, so these totals are not a promise of reclaimable
// space. Symbolic links are never followed.

import Darwin
import Foundation

/// Direct children only. Stops reading before building an unbounded array;
/// fdopendir owns the descriptor and never follows a symlink at the final
/// component of the requested directory.
enum FileDirectoryEntries {
    static func collect(_ path: String, maximum: Int)
        throws -> (names: [String], hadMore: Bool) {
        let fd = path.withCString { open($0, O_RDONLY | O_DIRECTORY | O_NOFOLLOW) }
        guard fd >= 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }
        guard let directory = fdopendir(fd) else {
            let code = errno
            close(fd)
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(code))
        }
        defer { closedir(directory) }

        let cap = max(0, maximum)
        var names: [String] = []
        names.reserveCapacity(min(cap, 512))
        var hadMore = false
        while true {
            errno = 0
            guard let item = readdir(directory) else {
                if errno != 0 {
                    throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
                }
                break
            }
            let name = withUnsafePointer(to: item.pointee.d_name) { tuplePointer in
                tuplePointer.withMemoryRebound(to: CChar.self,
                    capacity: MemoryLayout.size(ofValue: item.pointee.d_name)) {
                    String(cString: $0)
                }
            }
            if name == "." || name == ".." { continue }
            if names.count >= cap { hadMore = true; break }
            names.append(name)
        }
        return (names, hadMore)
    }
}

struct FileUsageItem: Identifiable, Hashable {
    let path: String
    let bytes: Int64

    var id: String { path }
    var name: String { (path as NSString).lastPathComponent }
}

struct FileUsageReport {
    let root: String
    let logicalBytes: Int64
    let fileCount: Int
    let directoryCount: Int
    let inaccessibleCount: Int
    let skippedLinkCount: Int
    let scannedCount: Int
    let truncated: Bool
    let topLevel: [FileUsageItem]
    let largestFiles: [FileUsageItem]
}

enum FileDiskUsage {
    static let maximumEntries = 50_000
    static let maximumDepth = 48
    static let largestFileCount = 100

    private struct DirectoryID: Hashable {
        let device: UInt64
        let inode: UInt64
        init(_ value: stat) {
            device = UInt64(bitPattern: Int64(value.st_dev))
            inode = UInt64(value.st_ino)
        }
    }

    private struct Pending {
        let path: String
        let depth: Int
        let firstChild: String
    }

    private static func metadata(_ path: String) -> stat? {
        var value = stat()
        return path.withCString { Darwin.lstat($0, &value) } == 0 ? value : nil
    }

    private static func add(_ bytes: Int64, to value: inout Int64) {
        let (sum, overflow) = value.addingReportingOverflow(bytes)
        value = overflow ? Int64.max : sum
    }

    /// Scans one directory at a time with a strict entry/depth cap. The
    /// sandbox grant comes from Samae's existing access route; POSIX read
    /// permissions still apply. Cancellation is checked between entries.
    static func scan(_ root: String) async throws -> FileUsageReport {
        try Hotd0g.grant(root)
        guard let rootInfo = metadata(root),
              rootInfo.st_mode & mode_t(S_IFMT) == mode_t(S_IFDIR) else {
            throw CocoaError(.fileReadNoSuchFile)
        }

        var stack = [Pending(path: root, depth: 0, firstChild: "")]
        var seenDirectories = Set<DirectoryID>()
        var total: Int64 = 0
        var files = 0
        var directories = 0
        var inaccessible = 0
        var links = 0
        var scanned = 0
        var truncated = false
        var topTotals: [String: Int64] = [:]
        var largest: [FileUsageItem] = []

        while let current = stack.popLast() {
            try Task.checkCancellation()
            if scanned >= maximumEntries { truncated = true; break }
            scanned += 1
            guard let info = metadata(current.path) else {
                inaccessible += 1
                continue
            }
            let kind = info.st_mode & mode_t(S_IFMT)
            if kind == mode_t(S_IFLNK) {
                links += 1
                continue
            }
            if kind == mode_t(S_IFDIR) {
                guard seenDirectories.insert(DirectoryID(info)).inserted else { continue }
                directories += 1
                if current.depth >= maximumDepth { truncated = true; continue }
                do {
                    let remaining = max(0, maximumEntries - scanned - stack.count)
                    let listing = try FileDirectoryEntries.collect(
                        current.path, maximum: remaining)
                    if listing.hadMore { truncated = true }
                    for name in listing.names {
                        let child = (current.path as NSString).appendingPathComponent(name)
                        stack.append(Pending(path: child, depth: current.depth + 1,
                            firstChild: current.depth == 0 ? child : current.firstChild))
                    }
                } catch {
                    inaccessible += 1
                }
                continue
            }
            guard kind == mode_t(S_IFREG) else { continue }
            files += 1
            let bytes = max(Int64(0), Int64(info.st_size))
            add(bytes, to: &total)
            if !current.firstChild.isEmpty {
                var childTotal = topTotals[current.firstChild] ?? 0
                add(bytes, to: &childTotal)
                topTotals[current.firstChild] = childTotal
            }
            if largest.count < largestFileCount {
                largest.append(FileUsageItem(path: current.path, bytes: bytes))
            } else if let smallest = largest.indices.min(by: {
                largest[$0].bytes < largest[$1].bytes
            }), bytes > largest[smallest].bytes {
                largest[smallest] = FileUsageItem(path: current.path, bytes: bytes)
            }
        }

        let top = topTotals.map { FileUsageItem(path: $0.key, bytes: $0.value) }
            .sorted { $0.bytes > $1.bytes }
        return FileUsageReport(
            root: root, logicalBytes: total, fileCount: files,
            directoryCount: directories, inaccessibleCount: inaccessible,
            skippedLinkCount: links, scannedCount: scanned, truncated: truncated,
            topLevel: top, largestFiles: largest.sorted { $0.bytes > $1.bytes })
    }
}
