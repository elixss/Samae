// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusFileFlags.swift
//  Samae
//
//  Owner-settable BSD flags that make writes, xattr removal, replacement and
//  directory changes fail with EPERM even after the owner and mode are
//  widened. Only the immutable and append flags are cleared here; other flags
//  are left alone.

import Foundation
import Darwin

enum SamaeTerminusFileFlags {
    static let lockMask: UInt32 = UInt32(UF_IMMUTABLE) | UInt32(UF_APPEND)

    /// Clears the lock flags and returns the saved mask (0 when none were set).
    /// Returns nil when the path could not be inspected or unlocked.
    static func clear(_ path: String) -> UInt32? {
        var st = stat()
        guard lstat(path, &st) == 0 else { return nil }
        let saved = UInt32(st.st_flags) & lockMask
        if saved == 0 { return 0 }
        let target = UInt32(st.st_flags) & ~lockMask
        guard path.withCString({ lchflags($0, target) }) == 0 else { return nil }
        var after = stat()
        guard lstat(path, &after) == 0 else { return nil }
        return (UInt32(after.st_flags) & lockMask) == 0 ? saved : nil
    }

    /// Restores only the flags saved by `clear`, leaving any other flags alone.
    @discardableResult
    static func restore(_ path: String, _ saved: UInt32) -> Bool {
        let wanted = saved & lockMask
        guard wanted != 0 else { return true }
        var st = stat()
        guard lstat(path, &st) == 0 else { return false }
        let current = UInt32(st.st_flags)
        if (current & wanted) == wanted { return true }
        guard path.withCString({ lchflags($0, current | wanted) }) == 0 else { return false }
        var after = stat()
        guard lstat(path, &after) == 0 else { return false }
        return (UInt32(after.st_flags) & wanted) == wanted
    }
}
