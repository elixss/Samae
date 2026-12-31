// SPDX-License-Identifier: GPL-3.0-only
// Host proof of the pre-rename receipt ordering used by ResolutionStore and
// SystemActionsStore. The iOS stores' fixed system paths are never opened.
import Foundation
import Darwin

enum Injected: Error { case beforeRename, afterRename }

func check(_ condition: @autoclosure () -> Bool, _ label: String) {
    guard condition() else { fatalError(label) }
}

func data(_ value: Int) -> Data {
    try! PropertyListSerialization.data(
        fromPropertyList: ["value": value], format: .binary, options: 0)
}

let fm = FileManager.default
let directory = fm.temporaryDirectory.appendingPathComponent("samae-store-journal-\(UUID().uuidString)")
try fm.createDirectory(at: directory, withIntermediateDirectories: false)
defer { try? fm.removeItem(at: directory) }

func contents(_ name: String) -> Data? {
    try? Data(contentsOf: directory.appendingPathComponent(name))
}

func mode(_ name: String) -> mode_t {
    var info = stat()
    check(directory.appendingPathComponent(name).path.withCString {
        lstat($0, &info)
    } == 0, "stat \(name)")
    return info.st_mode & 0o7777
}

func receiptValues(_ name: String) -> [Data] {
    let raw = contents(name)!
    let prefix = Data("SamaeWrittenV2\n".utf8)
    let absentPrefix = Data("SamaeAbsentPlannedV2\n".utf8)
    let header = raw.starts(with: prefix) ? prefix : absentPrefix
    check(raw.starts(with: header), "receipt header")
    return try! PropertyListSerialization.propertyList(
        from: Data(raw.dropFirst(header.count)), options: [], format: nil) as! [Data]
}

func absentReceiptAllows(_ current: Data?, marker: String) -> Bool {
    guard let current else { return true }
    return receiptValues(marker).filter { !$0.isEmpty }.contains(current)
}

func apply(_ name: String, replacement: Data, journal: String,
           failAt: PreferenceFileTransaction.Checkpoint? = nil) throws {
    // Both stores verify [previous live value, intended value] before rename.
    let before = contents(name)
    let pair = try PropertyListSerialization.data(
        fromPropertyList: [before ?? Data(), replacement], format: .binary, options: 0)
    let prefix = Data((journal.hasSuffix(".marker")
                       ? "SamaeAbsentPlannedV2\n" : "SamaeWrittenV2\n").utf8)
    try (prefix + pair).write(to: directory.appendingPathComponent(journal), options: .atomic)
    try PreferenceFileTransaction.replace(
        in: directory, fileName: name,
        checkpoint: { point in
            switch (point, failAt) {
            case (.beforeRename, .beforeRename): throw Injected.beforeRename
            case (.beforeReadback, .beforeReadback): throw Injected.afterRename
            default: break
            }
        }) { _ in replacement }
}

// Originally absent: a pre-rename fault leaves the intended-content receipt
// while the live file is absent. Both states are unambiguous and retryable.
let pending = Data("SamaeAbsentPendingV1\n".utf8)
try pending.write(to: directory.appendingPathComponent("absent.marker"))
do {
    try apply("absent.plist", replacement: data(1), journal: "absent.marker",
              failAt: .beforeRename)
    fatalError("expected pre-rename failure")
} catch Injected.beforeRename {}
check(contents("absent.plist") == nil, "pre-rename fault created absent target")
check(receiptValues("absent.marker") == [Data(), data(1)], "pre-rename receipt missing")
check(!absentReceiptAllows(Data(), marker: "absent.marker"), "zero-byte foreign file accepted")
try apply("absent.plist", replacement: data(1), journal: "absent.marker")
check(contents("absent.plist") == data(1), "absent retry did not commit")
check(receiptValues("absent.marker") == [Data(), data(1)], "absent retry lacks receipt")

// A -> B fails before rename: the receipt still permits live A and retry B.
do {
    try apply("absent.plist", replacement: data(4), journal: "absent.marker",
              failAt: .beforeRename)
    fatalError("expected second absent pre-rename failure")
} catch Injected.beforeRename {}
check(contents("absent.plist") == data(1), "second absent fault changed live A")
check(receiptValues("absent.marker") == [data(1), data(4)], "absent A/B receipt missing")
check(absentReceiptAllows(data(1), marker: "absent.marker"), "absent A/B restore gate")
try apply("absent.plist", replacement: data(4), journal: "absent.marker")
check(contents("absent.plist") == data(4), "second absent retry did not commit")

// Originally present: a pre-rename fault must preserve both original file
// and its prior journal. A post-rename failure must leave the new journal.
let original = data(2)
try original.write(to: directory.appendingPathComponent("present.plist"))
try original.write(to: directory.appendingPathComponent("present.backup"))
check(chmod(directory.appendingPathComponent("present.plist").path, 0o640) == 0,
      "set original mode")
let originalMode = mode("present.plist")
try apply("present.plist", replacement: data(3), journal: "present.written")
check(mode("present.plist") == originalMode, "apply changed original mode")
check(chmod(directory.appendingPathComponent("present.plist").path, 0o600) == 0,
      "simulate external chmod")
check(mode("present.plist") != originalMode, "metadata drift was not detected")
check(chmod(directory.appendingPathComponent("present.plist").path, originalMode) == 0,
      "restore test mode")
do {
    try apply("present.plist", replacement: data(5), journal: "present.written",
              failAt: .beforeRename)
    fatalError("expected pre-rename failure")
} catch Injected.beforeRename {}
check(contents("present.plist") == data(3), "pre-rename fault changed applied A")
check(receiptValues("present.written") == [data(3), data(5)], "present A/B receipt missing")
check(contents("present.backup") == original, "pre-rename fault changed original O")
do {
    try apply("present.plist", replacement: data(5), journal: "present.written",
              failAt: .beforeReadback)
    fatalError("expected post-rename failure")
} catch Injected.afterRename {}
check(contents("present.plist") == data(5), "post-rename fault lost commit")
check(receiptValues("present.written") == [data(3), data(5)], "post-rename receipt changed")
check(contents("present.backup") == original, "backup changed")

// Restore O, repeat it, then apply C. Keeping the original and receipt as a
// unit makes restore idempotent and preserves the first-ever backup.
check(receiptValues("present.written").contains(contents("present.plist")!),
      "restore gate rejected committed B")
try PreferenceFileTransaction.replace(
    in: directory, fileName: "present.plist") { _ in original }
check(contents("present.plist") == original, "restore did not return O")
check(contents("present.backup") == original && contents("present.written") != nil,
      "restore discarded its consistent receipt")
check(contents("present.plist") == contents("present.backup"), "repeat restore not idempotent")
try apply("present.plist", replacement: data(6), journal: "present.written")
check(contents("present.plist") == data(6), "apply after restore failed")
check(contents("present.backup") == original, "apply after restore replaced O backup")
check(receiptValues("present.written") == [original, data(6)],
      "apply after restore receipt wrong")

// Explicit reset clears the write journal together with the target/backup.
try fm.removeItem(at: directory.appendingPathComponent("present.plist"))
try fm.removeItem(at: directory.appendingPathComponent("present.backup"))
try fm.removeItem(at: directory.appendingPathComponent("present.written"))
check(contents("present.written") == nil, "reset left written journal")
print("STORE_JOURNAL_HOST PASS absent-A-B present-O-A-B restore-twice apply-C reset")
