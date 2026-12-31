// SPDX-License-Identifier: GPL-3.0-only
// Host-only symbols needed to typecheck PlistStore without building the app.
import Foundation

func L(_ text: String) -> String { text }

enum Hotd0g {
    static var accessRouteDescription: String { "host stub" }
    static func grant(_ path: String) throws { _ = path }
}

final class SamaeLog {
    static let shared = SamaeLog()
    func append(_ text: String) { _ = text }
}
