// SPDX-License-Identifier: GPL-3.0-only
// Host-only tests. Every path is inside a fresh temporary directory.
import Darwin
import Foundation

private enum Injected: Error { case stop }

private func check(_ condition: @autoclosure () -> Bool, _ message: String) {
    guard condition() else {
        fputs("FAIL \(message)\n", stderr)
        exit(1)
    }
}

private func plist(_ value: Int) -> Data {
    try! PropertyListSerialization.data(fromPropertyList: ["value": value],
                                        format: .binary, options: 0)
}

private func value(_ url: URL) -> Int? {
    guard let data = try? Data(contentsOf: url),
          let dictionary = try? PropertyListSerialization.propertyList(from: data,
                                                                      format: nil) as? [String: Int] else {
        return nil
    }
    return dictionary["value"]
}

private func info(_ url: URL) -> stat {
    var result = stat()
    check(lstat(url.path, &result) == 0, "stat \(url.lastPathComponent)")
    return result
}

private func temporaryFiles(_ directory: URL) -> [URL] {
    let names = (try? FileManager.default.contentsOfDirectory(atPath: directory.path)) ?? []
    return names.filter { $0.contains(".samae-") && $0.hasSuffix(".tmp") }
        .map { directory.appendingPathComponent($0) }
}

private func noTemporaryFiles(_ directory: URL) -> Bool {
    temporaryFiles(directory).isEmpty
}

private func expectFailure(_ name: String, _ operation: () throws -> Void) {
    do {
        try operation()
        check(false, "\(name) unexpectedly succeeded")
    } catch { }
}

private func replace(in directory: URL, fileName: String,
                     onCommit: (() -> Void)? = nil,
                     checkpoint: ((PreferenceFileTransaction.Checkpoint) throws -> Void)? = nil,
                     prepare: (Data?) throws -> Data) throws {
    try PreferenceFileTransaction.replace(in: directory, fileName: fileName,
                                          expectedOwnerUID: getuid(),
                                          onCommit: onCommit, checkpoint: checkpoint,
                                          prepare: prepare)
}

let root = FileManager.default.temporaryDirectory
    .appendingPathComponent("samae-prefs-host-\(UUID().uuidString)", isDirectory: true)
try FileManager.default.createDirectory(at: root, withIntermediateDirectories: false)
defer { try? FileManager.default.removeItem(at: root) }

let existing = root.appendingPathComponent("existing.plist")
try plist(1).write(to: existing)
check(chmod(existing.path, 0o640) == 0, "set source mode")
expectFailure("foreign owner policy") {
    try PreferenceFileTransaction.replace(in: root, fileName: existing.lastPathComponent,
                                          expectedOwnerUID: getuid() + 1) { _ in plist(99) }
}
check(value(existing) == 1, "foreign owner gate did not change file")
let before = info(existing)
try replace(in: root, fileName: existing.lastPathComponent) { data in
    check(data == plist(1), "pinned source bytes")
    return plist(2)
}
let after = info(existing)
check(value(existing) == 2, "existing plist replaced")
check(before.st_ino != after.st_ino, "atomic replacement changes pathname inode")
check(before.st_uid == after.st_uid && before.st_gid == after.st_gid,
      "owner and group retained")
check((before.st_mode & 0o7777) == (after.st_mode & 0o7777), "mode retained")
check(noTemporaryFiles(root), "no temp after existing replacement")

let fresh = root.appendingPathComponent("fresh.plist")
try replace(in: root, fileName: fresh.lastPathComponent) { data in
    check(data == nil, "missing source distinguished")
    return plist(3)
}
check(value(fresh) == 3, "new plist created")
check((info(fresh).st_mode & 0o7777) == 0o600, "new plist mode 0600")

for checkpoint in [PreferenceFileTransaction.Checkpoint.temporaryCreated,
                   .beforeRename] {
    try plist(4).write(to: existing)
    var committed = false
    expectFailure("pre-commit fault \(checkpoint)") {
        try replace(in: root, fileName: existing.lastPathComponent,
                                              onCommit: { committed = true },
                                              checkpoint: { step in
            if step == checkpoint { throw Injected.stop }
        }) { _ in plist(5) }
    }
    check(!committed, "pre-commit fault did not claim commit")
    check(value(existing) == 4, "pre-commit fault kept original")
    check(noTemporaryFiles(root), "pre-commit fault cleaned temp")
}

try plist(6).write(to: existing)
expectFailure("source changed before rename") {
    try replace(in: root, fileName: existing.lastPathComponent) { _ in
        try plist(7).write(to: existing)
        return plist(8)
    }
}
check(value(existing) == 7, "concurrent source update not overwritten")
check(noTemporaryFiles(root), "changed-source fault cleaned temp")

try plist(15).write(to: existing)
expectFailure("source inode replaced before rename") {
    try replace(in: root, fileName: existing.lastPathComponent) { _ in
        let other = root.appendingPathComponent("other.plist")
        try plist(16).write(to: other)
        check(rename(other.path, existing.path) == 0, "replace inode fixture")
        return plist(17)
    }
}
check(value(existing) == 16, "concurrent inode replacement not overwritten")
check(noTemporaryFiles(root), "changed-inode fault cleaned temp")

try plist(18).write(to: existing)
expectFailure("source mode changed before rename") {
    try replace(in: root, fileName: existing.lastPathComponent) { _ in
        check(chmod(existing.path, 0o600) == 0, "change mode fixture")
        return plist(19)
    }
}
check(value(existing) == 18, "concurrent mode change not overwritten")
check(noTemporaryFiles(root), "changed-mode fault cleaned temp")

try plist(20).write(to: existing)
var committedDuringRace = false
expectFailure("source changed after final pre-swap check") {
    try replace(in: root, fileName: existing.lastPathComponent,
                                          onCommit: { committedDuringRace = true },
                                          checkpoint: { step in
        if step == .beforeRename { try plist(21).write(to: existing) }
    }) { _ in plist(22) }
}
check(committedDuringRace, "atomic exchange reports uncertain commit")
check(value(existing) == 22, "new live value visible after exchange race")
let raceRecovery = temporaryFiles(root)
check(raceRecovery.count == 1 && value(raceRecovery[0]) == 21,
      "concurrent value preserved at displaced pathname")
try FileManager.default.removeItem(at: raceRecovery[0])

let appearing = root.appendingPathComponent("appearing.plist")
var committedAppearance = false
expectFailure("new target appeared before rename") {
    try replace(in: root, fileName: appearing.lastPathComponent,
                                          onCommit: { committedAppearance = true },
                                          checkpoint: { step in
        if step == .beforeRename { try plist(23).write(to: appearing) }
    }) { _ in plist(24) }
}
check(!committedAppearance && value(appearing) == 23,
      "exclusive rename preserved concurrent new target")
check(noTemporaryFiles(root), "exclusive rename fault cleaned temp")

try plist(9).write(to: existing)
var committedBeforeReadback = false
expectFailure("readback mismatch") {
    try replace(in: root, fileName: existing.lastPathComponent,
                                          onCommit: { committedBeforeReadback = true },
                                          checkpoint: { step in
        if step == .beforeReadback { try plist(10).write(to: existing) }
    }) { _ in plist(11) }
}
check(committedBeforeReadback, "post-rename fault reports possible commit")
check(value(existing) == 10, "post-commit mismatch detected")
let readbackRecovery = temporaryFiles(root)
check(readbackRecovery.count == 1 && value(readbackRecovery[0]) == 9,
      "post-commit fault preserved displaced original")
try FileManager.default.removeItem(at: readbackRecovery[0])

let target = root.appendingPathComponent("target.plist")
let link = root.appendingPathComponent("link.plist")
try plist(12).write(to: target)
try FileManager.default.createSymbolicLink(at: link, withDestinationURL: target)
expectFailure("symlink source") {
    try replace(in: root, fileName: link.lastPathComponent) { _ in plist(13) }
}
check(value(target) == 12, "symlink target untouched")

let hardlink = root.appendingPathComponent("hardlink.plist")
check(linkat(AT_FDCWD, target.path, AT_FDCWD, hardlink.path, 0) == 0,
      "create hardlink fixture")
expectFailure("hardlinked source") {
    try replace(in: root, fileName: target.lastPathComponent) { _ in plist(14) }
}
check(value(target) == 12, "hardlinked source untouched")

print("PREFERENCE_FILE_TRANSACTION PASS owner existing new precommit content/inode/mode races readback symlink hardlink")
