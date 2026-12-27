// SPDX-License-Identifier: GPL-3.0-only
//
// SQLite inspection from an app-private, bounded copy. The source is opened
// O_NOFOLLOW and checked by descriptor before/after copying. Live WAL/journal
// databases are refused rather than silently presenting stale rows.

import Darwin
import Foundation
import SQLite3

struct FileSQLiteTable: Identifiable, Hashable {
    let name: String
    var id: String { name }
}

struct FileSQLiteRows {
    let columns: [String]
    let rows: [[String]]
    let truncated: Bool
}

final class FileSQLiteSnapshot: @unchecked Sendable {
    let path: String
    init(path: String) { self.path = path }
    deinit { path.withCString { _ = unlink($0) } }
}

enum FileSQLiteReadOnly {
    private static let maximumSnapshotBytes: Int64 = 32 * 1024 * 1024
    private static let maximumTables = 300
    private static let maximumRows = 100
    private static let maximumColumns = 64
    private static let maximumTextBytes = 2_048

    private struct SQLiteError: LocalizedError {
        let detail: String
        var errorDescription: String? { detail }
    }

    private static func metadata(_ path: String) throws -> stat {
        var value = stat()
        guard path.withCString({ lstat($0, &value) }) == 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }
        return value
    }

    private static func requireNoJournal(_ path: String) throws {
        for suffix in ["-wal", "-journal"] {
            var value = stat()
            let result = (path + suffix).withCString { lstat($0, &value) }
            if result == 0 {
                throw SQLiteError(detail:
                    "This database has a WAL or rollback journal. A read-only copy could omit live changes; close the owning app and retry.")
            }
            if errno != ENOENT {
                throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
            }
        }
    }

    private static func unchanged(_ before: stat, _ after: stat) -> Bool {
        before.st_dev == after.st_dev && before.st_ino == after.st_ino &&
        before.st_size == after.st_size &&
        before.st_mtimespec.tv_sec == after.st_mtimespec.tv_sec &&
        before.st_mtimespec.tv_nsec == after.st_mtimespec.tv_nsec &&
        before.st_ctimespec.tv_sec == after.st_ctimespec.tv_sec &&
        before.st_ctimespec.tv_nsec == after.st_ctimespec.tv_nsec
    }

    /// Copies only an unchanged, non-journaled regular database into Samae's
    /// temporary container. Both size and transfer are capped at 32 MiB.
    static func snapshot(at path: String) throws -> FileSQLiteSnapshot {
        try Hotd0g.grant((path as NSString).deletingLastPathComponent)
        let before = try metadata(path)
        guard before.st_mode & mode_t(S_IFMT) == mode_t(S_IFREG),
              before.st_size >= 0, before.st_size <= maximumSnapshotBytes else {
            throw SQLiteError(detail:
                "SQLite preview requires a regular database no larger than 32 MB; symbolic links are not followed.")
        }
        try requireNoJournal(path)
        let source = path.withCString { open($0, O_RDONLY | O_NOFOLLOW) }
        guard source >= 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }
        defer { close(source) }
        var opened = stat()
        guard fstat(source, &opened) == 0, unchanged(before, opened) else {
            throw SQLiteError(detail: "Database changed while it was opened; retry the preview.")
        }

        let target = FileManager.default.temporaryDirectory
            .appendingPathComponent("SamaeSQLite-\(UUID().uuidString).sqlite")
        let targetPath = target.path
        let destination = targetPath.withCString {
            open($0, O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW, 0o600)
        }
        guard destination >= 0 else {
            throw NSError(domain: NSPOSIXErrorDomain, code: Int(errno))
        }
        var keep = false
        defer {
            close(destination)
            if !keep { targetPath.withCString { _ = unlink($0) } }
        }
        var remaining = Int(before.st_size)
        var buffer = [UInt8](repeating: 0, count: 64 * 1024)
        while remaining > 0 {
            let amount = buffer.withUnsafeMutableBytes { raw in
                Darwin.read(source, raw.baseAddress, min(raw.count, remaining))
            }
            if amount < 0 && errno == EINTR { continue }
            guard amount > 0 else {
                throw SQLiteError(detail: "Database read stopped before its recorded size.")
            }
            var offset = 0
            while offset < amount {
                let written = buffer.withUnsafeBytes { raw in
                    Darwin.write(destination, raw.baseAddress?.advanced(by: offset),
                                 amount - offset)
                }
                if written < 0 && errno == EINTR { continue }
                guard written > 0 else {
                    throw SQLiteError(detail: "Could not finish the private database copy.")
                }
                offset += written
            }
            remaining -= amount
        }
        var copied = stat(), after = stat()
        guard fsync(destination) == 0, fstat(destination, &copied) == 0,
              copied.st_size == before.st_size,
              fstat(source, &after) == 0, unchanged(before, after) else {
            throw SQLiteError(detail: "Database changed during the copy; retry the preview.")
        }
        try requireNoJournal(path)
        keep = true
        return FileSQLiteSnapshot(path: targetPath)
    }

    private static func withDatabase<T>(_ snapshot: FileSQLiteSnapshot,
        _ body: (OpaquePointer) throws -> T) throws -> T {
        let uri = URL(fileURLWithPath: snapshot.path).absoluteString + "?immutable=1"
        var handle: OpaquePointer?
        let status = sqlite3_open_v2(uri, &handle,
            SQLITE_OPEN_READONLY | SQLITE_OPEN_URI | SQLITE_OPEN_NOMUTEX, nil)
        guard status == SQLITE_OK, let db = handle else {
            let detail = handle.map { String(cString: sqlite3_errmsg($0)) } ??
                "SQLite could not open this file"
            if let handle { sqlite3_close(handle) }
            throw SQLiteError(detail: detail)
        }
        defer { sqlite3_close(db) }
        guard sqlite3_exec(db, "PRAGMA query_only=ON", nil, nil, nil) == SQLITE_OK else {
            throw SQLiteError(detail: String(cString: sqlite3_errmsg(db)))
        }
        return try body(db)
    }

    static func tables(in snapshot: FileSQLiteSnapshot) throws -> [FileSQLiteTable] {
        try withDatabase(snapshot) { db in
            let sql = "SELECT name FROM sqlite_master WHERE type='table' " +
                "AND name NOT LIKE 'sqlite_%' ORDER BY name LIMIT 301"
            var statement: OpaquePointer?
            guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK,
                  let stmt = statement else {
                throw SQLiteError(detail: String(cString: sqlite3_errmsg(db)))
            }
            defer { sqlite3_finalize(stmt) }
            var names: [FileSQLiteTable] = []
            while true {
                let step = sqlite3_step(stmt)
                if step == SQLITE_DONE { break }
                guard step == SQLITE_ROW else {
                    throw SQLiteError(detail: String(cString: sqlite3_errmsg(db)))
                }
                if names.count >= maximumTables { break }
                guard let text = sqlite3_column_text(stmt, 0) else { continue }
                names.append(FileSQLiteTable(name: String(cString: text)))
            }
            return names
        }
    }

    static func rows(in snapshot: FileSQLiteSnapshot,
                     table: String) throws -> FileSQLiteRows {
        guard !table.isEmpty, table.count <= 256, !table.contains("\0") else {
            throw SQLiteError(detail: "Invalid table name")
        }
        return try withDatabase(snapshot) { db in
            let quoted = "\"" + table.replacingOccurrences(of: "\"", with: "\"\"") + "\""
            let sql = "SELECT * FROM \(quoted) LIMIT \(maximumRows + 1)"
            var statement: OpaquePointer?
            guard sqlite3_prepare_v2(db, sql, -1, &statement, nil) == SQLITE_OK,
                  let stmt = statement else {
                throw SQLiteError(detail: String(cString: sqlite3_errmsg(db)))
            }
            defer { sqlite3_finalize(stmt) }
            let columnCount = Int(sqlite3_column_count(stmt))
            guard columnCount <= maximumColumns else {
                throw SQLiteError(detail: "This table has too many columns to preview.")
            }
            let columns = (0..<columnCount).map { index in
                sqlite3_column_name(stmt, Int32(index)).map(String.init(cString:)) ?? "?"
            }
            var values: [[String]] = []
            var truncated = false
            while true {
                let step = sqlite3_step(stmt)
                if step == SQLITE_DONE { break }
                guard step == SQLITE_ROW else {
                    throw SQLiteError(detail: String(cString: sqlite3_errmsg(db)))
                }
                if values.count == maximumRows { truncated = true; break }
                values.append((0..<columnCount).map { cell(stmt, Int32($0)) })
            }
            return FileSQLiteRows(columns: columns, rows: values,
                                  truncated: truncated)
        }
    }

    private static func cell(_ stmt: OpaquePointer, _ index: Int32) -> String {
        switch sqlite3_column_type(stmt, index) {
        case SQLITE_NULL:
            return "NULL"
        case SQLITE_INTEGER:
            return String(sqlite3_column_int64(stmt, index))
        case SQLITE_FLOAT:
            return String(format: "%.8g", sqlite3_column_double(stmt, index))
        case SQLITE_BLOB:
            return "<BLOB \(sqlite3_column_bytes(stmt, index)) bytes>"
        case SQLITE_TEXT:
            guard let pointer = sqlite3_column_text(stmt, index) else { return "" }
            let length = max(0, Int(sqlite3_column_bytes(stmt, index)))
            let count = min(length, maximumTextBytes)
            let data = Data(bytes: pointer, count: count)
            return String(decoding: data, as: UTF8.self) +
                (length > count ? "…" : "")
        default:
            return "?"
        }
    }
}
