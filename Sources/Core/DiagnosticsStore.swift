// SPDX-License-Identifier: GPL-3.0-only
//
// Read-only diagnostics for the mobile user's data volume. Powerlog is opened
// from a private APFS clone; crash reports and recordings are never modified.
// The database table/column probes follow the public Erosion-CN research
// (GPL-3.0): https://github.com/Kianuni/Erosion-CN

import Darwin
import Foundation
import SQLite3

@_silgen_name("fclonefileat")
private func diagnosticsFclonefileat(_ sourceFD: Int32, _ destinationDirectoryFD: Int32,
                                    _ destinationName: UnsafePointer<CChar>,
                                    _ flags: UInt32) -> Int32

private let diagnosticsMaxDatabaseBytes: Int64 = 512 * 1024 * 1024
private let diagnosticsMaxSidecarBytes: Int64 = 128 * 1024 * 1024
private let diagnosticsMaxExportBytes: Int64 = 1024 * 1024 * 1024

/// Walk every component from the root using directory descriptors. A symlink
/// anywhere in the path is rejected, including a parent swapped after a scan.
private func diagnosticsOpenNoSymlink(_ path: String, flags: Int32,
                                      mode: mode_t = 0) -> Int32 {
    guard path.hasPrefix("/") else { errno = EINVAL; return -1 }
    let parts = path.split(separator: "/", omittingEmptySubsequences: true)
    guard !parts.isEmpty,
          !parts.contains(where: { $0 == "." || $0 == ".." }) else {
        errno = EINVAL
        return -1
    }
    var parent = open("/", O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
    guard parent >= 0 else { return -1 }
    for part in parts.dropLast() {
        let next = String(part).withCString {
            openat(parent, $0, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        }
        let savedErrno = errno
        close(parent)
        guard next >= 0 else { errno = savedErrno; return -1 }
        parent = next
    }
    let leaf = String(parts[parts.count - 1])
    let descriptor = leaf.withCString { name in
        openat(parent, name, flags | O_NOFOLLOW | O_CLOEXEC, mode)
    }
    let savedErrno = errno
    close(parent)
    if descriptor < 0 { errno = savedErrno }
    return descriptor
}

/// Create the feature's own temporary directory relative to an anchored app
/// tmp descriptor. Names passed here are constants or generated UUIDs.
private func diagnosticsPrivateDirectory(_ childName: String,
                                         under rootName: String? = nil) throws -> URL {
    guard !childName.isEmpty, !childName.contains("/"),
          childName != ".", childName != ".." else {
        throw DiagnosticsReadError.invalid("Invalid private directory name.")
    }
    let base = FileManager.default.temporaryDirectory.resolvingSymlinksInPath()
    let baseFD = diagnosticsOpenNoSymlink(base.path, flags: O_RDONLY | O_DIRECTORY)
    guard baseFD >= 0 else {
        throw DiagnosticsReadError.unavailable("Could not open the private temporary root.")
    }
    defer { close(baseFD) }
    var parentFD = baseFD
    var parentURL = base
    if let rootName {
        guard !rootName.contains("/"), rootName != ".", rootName != ".." else {
            throw DiagnosticsReadError.invalid("Invalid private directory root.")
        }
        let created = rootName.withCString { mkdirat(baseFD, $0, 0o700) }
        guard created == 0 || errno == EEXIST else {
            throw DiagnosticsReadError.unavailable("Could not create the private export root.")
        }
        parentFD = rootName.withCString {
            openat(baseFD, $0, O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC)
        }
        guard parentFD >= 0 else {
            throw DiagnosticsReadError.invalid("The private export root is not a directory.")
        }
        parentURL = base.appendingPathComponent(rootName, isDirectory: true)
    }
    defer { if parentFD != baseFD { close(parentFD) } }
    guard childName.withCString({ mkdirat(parentFD, $0, 0o700) }) == 0 else {
        throw DiagnosticsReadError.unavailable("Could not create the private copy directory.")
    }
    return parentURL.appendingPathComponent(childName, isDirectory: true)
}

private func diagnosticsOpenRegular(_ path: String, maxBytes: Int64) throws -> (Int32, stat) {
    let fd = diagnosticsOpenNoSymlink(path, flags: O_RDONLY)
    guard fd >= 0 else {
        throw DiagnosticsReadError.unavailable("Could not open a regular file: \(path) (errno \(errno)).")
    }
    var info = stat()
    guard fstat(fd, &info) == 0, (info.st_mode & S_IFMT) == S_IFREG,
          info.st_size >= 0, info.st_size <= maxBytes else {
        close(fd)
        throw DiagnosticsReadError.invalid("The file type or size is not allowed: \(path).")
    }
    return (fd, info)
}

private func diagnosticsCopyOpened(_ sourceFD: Int32, sourceInfo: stat,
                                   destination: String, maxBytes: Int64) throws {
    guard sourceInfo.st_size <= maxBytes else {
        throw DiagnosticsReadError.invalid("The file exceeds the export size limit.")
    }
    let outputFD = diagnosticsOpenNoSymlink(destination,
        flags: O_WRONLY | O_CREAT | O_EXCL, mode: 0o600)
    guard outputFD >= 0 else {
        throw DiagnosticsReadError.unavailable("Could not create the private copy (errno \(errno)).")
    }
    var completed = false
    defer {
        close(outputFD)
        if !completed { destination.withCString { _ = unlink($0) } }
    }
    var capacity = statfs()
    if fstatfs(outputFD, &capacity) == 0 {
        let available = Double(capacity.f_bavail) * Double(capacity.f_bsize)
        guard available >= Double(sourceInfo.st_size) + Double(16 * 1024 * 1024) else {
            throw DiagnosticsReadError.unavailable("Not enough free space for the private copy.")
        }
    }
    guard lseek(sourceFD, 0, SEEK_SET) == 0 else {
        throw DiagnosticsReadError.invalid("Could not seek to the beginning of the file.")
    }
    var remaining = Int64(sourceInfo.st_size)
    var buffer = [UInt8](repeating: 0, count: 1024 * 1024)
    while remaining > 0 {
        if Task<Never, Never>.isCancelled { throw CancellationError() }
        let wanted = min(buffer.count, Int(remaining))
        let readCount = buffer.withUnsafeMutableBytes {
            read(sourceFD, $0.baseAddress, wanted)
        }
        if readCount < 0 && errno == EINTR { continue }
        guard readCount > 0 else {
            throw DiagnosticsReadError.invalid("The source changed while it was being copied.")
        }
        var offset = 0
        while offset < readCount {
            let written = buffer.withUnsafeBytes { bytes in
                write(outputFD, bytes.baseAddress!.advanced(by: offset), readCount - offset)
            }
            if written < 0 && errno == EINTR { continue }
            guard written > 0 else {
                throw DiagnosticsReadError.unavailable("Writing the private copy failed (errno \(errno)).")
            }
            offset += written
        }
        remaining -= Int64(readCount)
    }
    var after = stat(), output = stat()
    guard fstat(sourceFD, &after) == 0,
          after.st_dev == sourceInfo.st_dev, after.st_ino == sourceInfo.st_ino,
          after.st_size == sourceInfo.st_size,
          after.st_mtimespec.tv_sec == sourceInfo.st_mtimespec.tv_sec,
          after.st_mtimespec.tv_nsec == sourceInfo.st_mtimespec.tv_nsec,
          fstat(outputFD, &output) == 0, output.st_size == sourceInfo.st_size,
          fsync(outputFD) == 0 else {
        throw DiagnosticsReadError.invalid("The source changed or the private copy did not verify.")
    }
    completed = true
}

private func diagnosticsReadPrefix(_ path: String, limit: Int) throws -> Data {
    let (fd, info) = try diagnosticsOpenRegular(path,
        maxBytes: 128 * 1024 * 1024)
    defer { close(fd) }
    let wanted = min(limit, Int(info.st_size))
    guard wanted > 0 else { return Data() }
    var bytes = [UInt8](repeating: 0, count: wanted)
    var offset = 0
    while offset < wanted {
        let count = bytes.withUnsafeMutableBytes {
            read(fd, $0.baseAddress!.advanced(by: offset), wanted - offset)
        }
        if count < 0 && errno == EINTR { continue }
        if count <= 0 { break }
        offset += count
    }
    return Data(bytes.prefix(offset))
}

enum DiagnosticsReadError: LocalizedError {
    case unavailable(String)
    case invalid(String)

    var errorDescription: String? {
        switch self {
        case .unavailable(let text), .invalid(let text): return text
        }
    }
}

struct PowerlogSample: Identifiable, Sendable {
    let id = UUID()
    let time: Date
    let level: Double?
    let rawCapacity: Int?
    let nominalCapacity: Int?
    let designCapacity: Int?
    let cycleCount: Int?
    let voltage: Int?
    let current: Int?
    let cellTemperature: Double?
    let charging: Bool?
}

struct PowerlogThermalEvent: Identifiable, Sendable {
    let id = UUID()
    let time: Date
    /// Raw code from Powerlog. Its meaning varies by OS build.
    let levelCode: Int
}

enum CrashKind: String, Sendable {
    case jetsam = "Jetsam"
    case crash = "Crash"
    case system = "System"
}

struct CrashReportSummary: Identifiable, Sendable {
    let id: String
    let url: URL
    let name: String
    let kind: CrashKind
    let process: String
    let detail: String
    let modified: Date
    let size: Int64
}

struct VoiceMemoSummary: Identifiable, Sendable {
    let id: String
    let url: URL
    let title: String
    let modified: Date
    let size: Int64
    let duration: Double?
}

final class DiagnosticsExport: Identifiable {
    let id: UUID
    let url: URL
    private let directory: URL

    init(source: URL, name: String) throws {
        let exportID = UUID()
        id = exportID
        let safeName = name.components(separatedBy: CharacterSet(charactersIn: "/\\"))
            .joined(separator: "_").prefix(100)
        let filename = ["", ".", ".."].contains(String(safeName))
            ? "Export.bin" : String(safeName)
        directory = try diagnosticsPrivateDirectory(exportID.uuidString,
                                                    under: "SamaeDiagnostics")
        url = directory.appendingPathComponent(filename)
        do {
            let (sourceFD, sourceInfo) = try diagnosticsOpenRegular(
                source.path, maxBytes: diagnosticsMaxExportBytes)
            defer { close(sourceFD) }
            try diagnosticsCopyOpened(sourceFD, sourceInfo: sourceInfo,
                                      destination: url.path,
                                      maxBytes: diagnosticsMaxExportBytes)
        } catch {
            try? FileManager.default.removeItem(at: directory)
            throw error
        }
    }

    func cleanUp() { try? FileManager.default.removeItem(at: directory) }
    deinit { cleanUp() }
}

enum DiagnosticsStore {
    private static let exportLock = NSLock()
    private static var exportInProgress = false
    private static var oldExportsCleaned = false
    private static let exportRoot = FileManager.default.temporaryDirectory
        .resolvingSymlinksInPath()
        .appendingPathComponent("SamaeDiagnostics", isDirectory: true)
    static let powerlogPath = "/private/var/containers/Shared/SystemGroup/systemgroup.com.apple.powerlog/Library/BatteryLife/CurrentPowerlog.PLSQL"
    static let crashRoots = [
        "/private/var/containers/Shared/SystemGroup/systemgroup.com.apple.osanalytics/Library/Logs/DiagnosticReports",
        "/private/var/mobile/Library/Logs/CrashReporter",
    ]
    private static let audioExtensions: Set<String> = ["m4a", "qta", "wav", "caf"]

    private static func regularFile(_ path: String) -> stat? {
        var metadata = stat()
        guard lstat(path, &metadata) == 0,
              (metadata.st_mode & S_IFMT) == S_IFREG else { return nil }
        return metadata
    }

    private static func clone(_ source: String, to destination: String,
                              maxBytes: Int64) throws {
        let (sourceFD, sourceInfo) = try diagnosticsOpenRegular(source, maxBytes: maxBytes)
        defer { close(sourceFD) }
        let directory = (destination as NSString).deletingLastPathComponent
        let directoryFD = diagnosticsOpenNoSymlink(directory,
            flags: O_RDONLY | O_DIRECTORY)
        guard directoryFD >= 0 else {
            throw DiagnosticsReadError.unavailable("Could not open the private snapshot directory.")
        }
        defer { close(directoryFD) }
        let name = (destination as NSString).lastPathComponent
        let cloned = name.withCString {
            diagnosticsFclonefileat(sourceFD, directoryFD, $0, 0)
        }
        if cloned == 0 {
            let (cloneFD, cloneInfo) = try diagnosticsOpenRegular(
                destination, maxBytes: maxBytes)
            defer { close(cloneFD) }
            guard cloneInfo.st_size == sourceInfo.st_size else {
                throw DiagnosticsReadError.invalid("The APFS snapshot size changed during creation.")
            }
            return
        }
        guard sourceInfo.st_size <= 128 * 1024 * 1024 else {
            throw DiagnosticsReadError.unavailable(
                "APFS snapshot is unavailable for this large database.")
        }
        try diagnosticsCopyOpened(sourceFD, sourceInfo: sourceInfo,
                                  destination: destination,
                                  maxBytes: 128 * 1024 * 1024)
    }

    /// Reads only our private copy. No lock or write is taken on Powerlog or
    /// CloudRecordings, even when SQLite needs to inspect their WAL files.
    private static func withDatabaseSnapshot<T>(path: String,
                                                _ body: (OpaquePointer) throws -> T) throws -> T {
        let directory = try diagnosticsPrivateDirectory("SamaeSQLite-\(UUID().uuidString)")
        defer { try? FileManager.default.removeItem(at: directory) }
        let copy = directory.appendingPathComponent((path as NSString).lastPathComponent).path
        try clone(path, to: copy, maxBytes: diagnosticsMaxDatabaseBytes)
        for suffix in ["-wal", "-shm"] {
            var sidecarInfo = stat()
            if lstat(path + suffix, &sidecarInfo) == 0 {
                try clone(path + suffix, to: copy + suffix,
                          maxBytes: diagnosticsMaxSidecarBytes)
            } else if errno != ENOENT {
                throw DiagnosticsReadError.unavailable(
                    "Could not inspect a database sidecar (errno \(errno)).")
            }
        }
        var handle: OpaquePointer?
        let status = sqlite3_open_v2(copy, &handle,
                                     SQLITE_OPEN_READONLY | SQLITE_OPEN_NOMUTEX, nil)
        guard status == SQLITE_OK, let db = handle else {
            if let handle { sqlite3_close(handle) }
            throw DiagnosticsReadError.invalid("Could not read the database snapshot (SQLite \(status)).")
        }
        defer { sqlite3_close(db) }
        sqlite3_busy_timeout(db, 1000)
        return try body(db)
    }

    private static func quoted(_ identifier: String) -> String {
        "\"" + identifier.replacingOccurrences(of: "\"", with: "\"\"") + "\""
    }

    private static func tables(_ db: OpaquePointer) -> [String] {
        var stmt: OpaquePointer?
        guard sqlite3_prepare_v2(db,
                "SELECT name FROM sqlite_master WHERE type='table' LIMIT 512", -1,
                &stmt, nil) == SQLITE_OK, let stmt else { return [] }
        defer { sqlite3_finalize(stmt) }
        var names: [String] = []
        while names.count < 512 && sqlite3_step(stmt) == SQLITE_ROW {
            if sqlite3_column_bytes(stmt, 0) <= 512,
               let value = sqlite3_column_text(stmt, 0) {
                names.append(String(cString: value))
            }
        }
        return names
    }

    private static func columns(_ db: OpaquePointer, table: String) -> Set<String> {
        var stmt: OpaquePointer?
        let sql = "PRAGMA table_info(\(quoted(table)))"
        guard sqlite3_prepare_v2(db, sql, -1, &stmt, nil) == SQLITE_OK,
              let stmt else { return [] }
        defer { sqlite3_finalize(stmt) }
        var names = Set<String>()
        while names.count < 256 && sqlite3_step(stmt) == SQLITE_ROW {
            if sqlite3_column_bytes(stmt, 1) <= 512,
               let value = sqlite3_column_text(stmt, 1) {
                names.insert(String(cString: value))
            }
        }
        return names
    }

    private static func int(_ stmt: OpaquePointer, _ column: Int32) -> Int? {
        sqlite3_column_type(stmt, column) == SQLITE_NULL ? nil : Int(sqlite3_column_int64(stmt, column))
    }

    private static func double(_ stmt: OpaquePointer, _ column: Int32) -> Double? {
        sqlite3_column_type(stmt, column) == SQLITE_NULL ? nil : sqlite3_column_double(stmt, column)
    }

    private static func text(_ stmt: OpaquePointer, _ column: Int32) -> String? {
        guard sqlite3_column_type(stmt, column) != SQLITE_NULL,
              sqlite3_column_bytes(stmt, column) <= 4096,
              let value = sqlite3_column_text(stmt, column) else { return nil }
        return String(cString: value)
    }

    private static func plausibleDate(_ timestamp: Double) -> Date? {
        guard timestamp.isFinite else { return nil }
        let unix = Date(timeIntervalSince1970: timestamp)
        let year = Calendar(identifier: .gregorian).component(.year, from: unix)
        if (2020...2100).contains(year) { return unix }
        let cocoa = Date(timeIntervalSinceReferenceDate: timestamp)
        let cocoaYear = Calendar(identifier: .gregorian).component(.year, from: cocoa)
        return (2020...2100).contains(cocoaYear) ? cocoa : nil
    }

    private static func boundedInt(_ value: Int?, _ range: ClosedRange<Int>) -> Int? {
        guard let value, range.contains(value) else { return nil }
        return value
    }

    static func powerlogSamples() throws -> [PowerlogSample] {
        try Hotd0g.grant((powerlogPath as NSString).deletingLastPathComponent)
        return try withDatabaseSnapshot(path: powerlogPath) { db in
            let names = tables(db)
            let candidates = ["PLBatteryAgent_EventBackward_Battery",
                              "PLBatteryAgent_EventForward_Battery",
                              "PLBatteryAgent_EventBackward_BatteryUI"]
            guard let table = candidates.first(where: { names.contains($0) }) ??
                    names.first(where: { $0.contains("PLBatteryAgent") && $0.hasSuffix("_Battery") }) else {
                throw DiagnosticsReadError.unavailable("No battery sample table exists in this Powerlog snapshot.")
            }
            let available = columns(db, table: table)
            guard available.contains("timestamp") else {
                throw DiagnosticsReadError.invalid("Powerlog battery table has no timestamp column.")
            }
            func field(_ options: [String]) -> String {
                options.first(where: { available.contains($0) }).map(quoted) ?? "NULL"
            }
            let sql = """
                SELECT timestamp, \(field(["Level"])),
                  \(field(["AppleRawMaxCapacity", "RawMaxCapacity", "MaxCapacity"])),
                  \(field(["NominalChargeCapacity"])),
                  \(field(["DesignCapacity"])), \(field(["CycleCount"])),
                  \(field(["Voltage"])), \(field(["InstantAmperage", "Amperage"])),
                  \(field(["Temperature"])), \(field(["IsCharging"]))
                FROM \(quoted(table)) ORDER BY timestamp DESC LIMIT 25
                """
            var statement: OpaquePointer?
            guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK,
                  let statement else {
                throw DiagnosticsReadError.invalid("Powerlog battery query was refused by SQLite.")
            }
            defer { sqlite3_finalize(statement) }
            var samples: [PowerlogSample] = []
            while sqlite3_step(statement) == SQLITE_ROW {
                guard let rawTime = double(statement, 0),
                      let time = plausibleDate(rawTime) else { continue }
                let temperature = double(statement, 8).map {
                    abs($0) > 120 ? $0 / 100 : $0
                }.flatMap { (-20...80).contains($0) ? $0 : nil }
                let level = double(statement, 1).flatMap { (0...100).contains($0) ? $0 : nil }
                samples.append(PowerlogSample(
                    time: time, level: level,
                    rawCapacity: boundedInt(int(statement, 2), 100...10_000),
                    nominalCapacity: boundedInt(int(statement, 3), 100...10_000),
                    designCapacity: boundedInt(int(statement, 4), 100...10_000),
                    cycleCount: boundedInt(int(statement, 5), 0...10_000),
                    voltage: boundedInt(int(statement, 6), 2_000...6_000),
                    current: boundedInt(int(statement, 7), -20_000...20_000),
                    cellTemperature: temperature,
                    charging: int(statement, 9).map { $0 != 0 }))
            }
            return samples
        }
    }

    static func powerlogThermalEvents() throws -> [PowerlogThermalEvent] {
        try Hotd0g.grant((powerlogPath as NSString).deletingLastPathComponent)
        return try withDatabaseSnapshot(path: powerlogPath) { db in
            let names = tables(db)
            let candidates = ["PLThermalAgent_EventPoint_ThermalStatus",
                              "PLXPCAgent_EventPoint_ThermalLevel",
                              "PLThermalMonitorAgent_EventPoint_ThermalLevel"]
            guard let table = candidates.first(where: { names.contains($0) }) ??
                    names.first(where: { $0.localizedCaseInsensitiveContains("Thermal") &&
                        $0.contains("Event") }) else { return [] }
            let available = columns(db, table: table)
            guard available.contains("timestamp"),
                  let levelColumn = ["ThermalLevel", "thermalLevel", "Level", "State"]
                    .first(where: available.contains) else { return [] }
            let sql = "SELECT timestamp, \(quoted(levelColumn)) FROM \(quoted(table)) ORDER BY timestamp DESC LIMIT 20"
            var statement: OpaquePointer?
            guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK,
                  let statement else { return [] }
            defer { sqlite3_finalize(statement) }
            var events: [PowerlogThermalEvent] = []
            while sqlite3_step(statement) == SQLITE_ROW {
                guard let rawTime = double(statement, 0),
                      let time = plausibleDate(rawTime),
                      let level = int(statement, 1) else { continue }
                events.append(PowerlogThermalEvent(time: time, levelCode: level))
            }
            return events
        }
    }

    private static func reportHeader(_ path: String) -> [String: Any] {
        guard let bytes = try? diagnosticsReadPrefix(path, limit: 65_536),
              let first = String(data: bytes, encoding: .utf8)?.components(separatedBy: .newlines).first,
              let json = first.data(using: .utf8),
              let header = try? JSONSerialization.jsonObject(with: json) as? [String: Any] else { return [:] }
        return header
    }

    static func crashReports() throws -> [CrashReportSummary] {
        let manager = FileManager.default
        var scannedAnyRoot = false
        var reports: [CrashReportSummary] = []
        for root in crashRoots {
            do { try Hotd0g.grant(root) } catch { continue }
            for directory in [root, root + "/Retired"] {
                guard let names = try? manager.contentsOfDirectory(atPath: directory) else { continue }
                scannedAnyRoot = true
                for name in names.sorted(by: >).prefix(1000) {
                    let lower = name.lowercased()
                    guard lower.hasSuffix(".ips") || lower.hasSuffix(".crash") ||
                          lower.hasSuffix(".panic") else { continue }
                    let path = directory + "/" + name
                    guard let info = regularFile(path), info.st_size > 0 else { continue }
                    let header = reportHeader(path)
                    let bug = (header["bug_type"] as? String) ??
                        (header["bug_type"] as? NSNumber)?.stringValue ?? ""
                    let kind: CrashKind = bug == "298" || lower.contains("jetsam") ? .jetsam :
                        (bug == "210" || lower.contains("panic") || lower.contains("watchdog") ? .system : .crash)
                    let process = (header["app_name"] as? String) ??
                        (header["name"] as? String) ?? name
                    let detail = (header["exception"] as? String) ??
                        (header["description"] as? String) ??
                        (bug.isEmpty ? kind.rawValue : "bug_type \(bug)")
                    reports.append(CrashReportSummary(
                        id: path, url: URL(fileURLWithPath: path), name: name,
                        kind: kind, process: process, detail: detail,
                        modified: Date(timeIntervalSince1970: TimeInterval(info.st_mtimespec.tv_sec)),
                        size: Int64(info.st_size)))
                }
            }
        }
        guard scannedAnyRoot else {
            throw DiagnosticsReadError.unavailable("Crash report directories are not readable on this device.")
        }
        return reports.sorted { $0.modified > $1.modified }.prefix(250).map { $0 }
    }

    static func crashPreview(_ report: CrashReportSummary) throws -> String {
        try Hotd0g.grant(report.url.deletingLastPathComponent().path)
        let bytes = try diagnosticsReadPrefix(report.url.path, limit: 200_000)
        return String(decoding: bytes, as: UTF8.self)
    }

    private struct MemoMetadata {
        let title: String
        let duration: Double?
    }

    private static func memoMetadata(from database: String) -> [String: MemoMetadata] {
        guard let result = try? withDatabaseSnapshot(path: database, { db -> [String: MemoMetadata] in
            let table = tables(db).first { $0.uppercased().contains("CLOUDRECORDING") ||
                $0.uppercased() == "ZRECORDING" }
            guard let table else { return [:] }
            let available = columns(db, table: table)
            guard let pathField = ["ZPATH", "ZFILENAME"].first(where: available.contains) else { return [:] }
            func field(_ name: String) -> String { available.contains(name) ? quoted(name) : "NULL" }
            let sql = "SELECT \(quoted(pathField)), \(field("ZCUSTOMLABELFORSORTING")), \(field("ZCUSTOMLABEL")), \(field("ZDURATION")) FROM \(quoted(table)) WHERE \(quoted(pathField)) IS NOT NULL LIMIT 3000"
            var statement: OpaquePointer?
            guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK,
                  let statement else { return [:] }
            defer { sqlite3_finalize(statement) }
            var mapping: [String: MemoMetadata] = [:]
            var rowCount = 0
            while rowCount < 3000 && sqlite3_step(statement) == SQLITE_ROW {
                rowCount += 1
                guard let rawPath = text(statement, 0), !rawPath.isEmpty else { continue }
                let title = [text(statement, 1), text(statement, 2)]
                    .compactMap { $0?.trimmingCharacters(in: .whitespacesAndNewlines) }
                    .first(where: { !$0.isEmpty }) ?? ""
                let duration = double(statement, 3).flatMap { (0...86_400).contains($0) ? $0 : nil }
                let key = (rawPath as NSString).lastPathComponent
                let metadata = MemoMetadata(title: title, duration: duration)
                mapping[key] = metadata
                mapping[(key as NSString).deletingPathExtension] = metadata
            }
            return mapping
        }) else { return [:] }
        return result
    }

    static func voiceMemos() throws -> [VoiceMemoSummary] {
        let manager = FileManager.default
        var roots: [String] = []
        if let app = ContainerLookup.dataContainer(forApp: "com.apple.VoiceMemos") {
            roots.append(app)
        }
        roots += ContainerLookup.appGroupContainers(forApp: "com.apple.VoiceMemos")
            .filter { $0.group.localizedCaseInsensitiveContains("VoiceMemos") }
            .map { $0.path }
        // System apps do not always ship an archived entitlements plist. Try
        // the App Group's own container-manager identity as a bounded fallback.
        try? Hotd0g.grant(ContainerLookup.appGroupRoot)
        if let groups = try? manager.contentsOfDirectory(atPath: ContainerLookup.appGroupRoot) {
            for name in groups.sorted().prefix(1000) where UUID(uuidString: name) != nil {
                let path = ContainerLookup.appGroupRoot + "/" + name
                try? Hotd0g.grant(path)
                if ContainerLookup.identity(of: path)?
                    .localizedCaseInsensitiveContains("VoiceMemos") == true {
                    roots.append(path)
                }
            }
        }
        let media = "/private/var/mobile/Media/Recordings"
        if (try? Hotd0g.grant(media)) != nil,
           manager.isReadableFile(atPath: media) { roots.append(media) }
        roots = Array(Set(roots)).sorted()
        guard !roots.isEmpty else {
            throw DiagnosticsReadError.unavailable("No readable Voice Memos container was found.")
        }
        var metadata: [String: MemoMetadata] = [:]
        var paths = Set<String>()
        var visited = Set<String>()
        var scanned = 0
        func scan(_ directory: String, depth: Int) {
            guard depth <= 2, scanned < 3000,
                  visited.insert(directory).inserted else { return }
            try? Hotd0g.grant(directory)
            guard let names = try? manager.contentsOfDirectory(atPath: directory) else { return }
            for name in names {
                if scanned >= 3000 { break }
                scanned += 1
                let path = directory + "/" + name
                var info = stat()
                guard lstat(path, &info) == 0 else { continue }
                if (info.st_mode & S_IFMT) == S_IFDIR {
                    if depth < 2 { scan(path, depth: depth + 1) }
                    continue
                }
                guard (info.st_mode & S_IFMT) == S_IFREG else { continue }
                let lower = name.lowercased()
                if audioExtensions.contains((lower as NSString).pathExtension), info.st_size > 0 {
                    paths.insert(path)
                } else if lower.hasSuffix(".db") && lower.contains("recording") {
                    for (key, value) in memoMetadata(from: path) where metadata[key] == nil {
                        metadata[key] = value
                    }
                }
            }
        }
        for root in roots {
            for suffix in ["/Recordings", "/Documents/Recordings",
                           "/Library/Application Support/com.apple.voicememos/Recordings",
                           "/Documents", ""] {
                scan(root + suffix, depth: 0)
            }
        }
        let results: [VoiceMemoSummary] = paths.compactMap { path in
            guard let info = regularFile(path), info.st_size > 0 else { return nil }
            let name = (path as NSString).lastPathComponent
            let stem = (name as NSString).deletingPathExtension
            let meta = metadata[name] ?? metadata[stem]
            return VoiceMemoSummary(
                id: path, url: URL(fileURLWithPath: path),
                title: meta?.title.isEmpty == false ? meta!.title : stem,
                modified: Date(timeIntervalSince1970: TimeInterval(info.st_mtimespec.tv_sec)),
                size: Int64(info.st_size), duration: meta?.duration)
        }
        return results.sorted { $0.modified > $1.modified }
    }

    static func export(_ path: URL, name: String) throws -> DiagnosticsExport {
        cleanupStaleExports()
        exportLock.lock()
        guard !exportInProgress else {
            exportLock.unlock()
            throw DiagnosticsReadError.unavailable("Another diagnostic export is still running.")
        }
        exportInProgress = true
        exportLock.unlock()
        defer {
            exportLock.lock()
            exportInProgress = false
            exportLock.unlock()
        }
        let source = path.standardizedFileURL.path
        let roots = crashRoots + [ContainerLookup.dataRoot,
                                  ContainerLookup.appGroupRoot,
                                  "/private/var/mobile/Media/Recordings"]
        guard roots.contains(where: { source.hasPrefix($0 + "/") }) else {
            throw DiagnosticsReadError.invalid("This export path is outside the diagnostic roots.")
        }
        try Hotd0g.grant((source as NSString).deletingLastPathComponent)
        return try DiagnosticsExport(source: URL(fileURLWithPath: source), name: name)
    }

    /// Once per process, remove temp copies left by a previous interrupted
    /// launch. The root is private to this feature and only UUID children are
    /// considered; current-process share sheets are left alone.
    static func cleanupStaleExports() {
        exportLock.lock()
        guard !oldExportsCleaned, !exportInProgress else {
            exportLock.unlock()
            return
        }
        oldExportsCleaned = true
        defer { exportLock.unlock() }
        guard let names = try? FileManager.default.contentsOfDirectory(atPath: exportRoot.path) else {
            return
        }
        for name in names where UUID(uuidString: name) != nil {
            let candidate = exportRoot.appendingPathComponent(name, isDirectory: true)
            var info = stat()
            guard lstat(candidate.path, &info) == 0,
                  (info.st_mode & S_IFMT) == S_IFDIR else { continue }
            try? FileManager.default.removeItem(at: candidate)
        }
    }
}
