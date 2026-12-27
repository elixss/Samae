// SPDX-License-Identifier: GPL-3.0-only

import Combine
import Foundation

/// Local navigation history only. Paths are not probed or granted while the
/// browser home screen is shown; a saved location is checked when opened.
@MainActor final class FileBrowserHistory: ObservableObject {
    static let shared = FileBrowserHistory()

    @Published private(set) var favorites: [String]
    @Published private(set) var recentDirectories: [String]

    private let defaults = UserDefaults.standard
    private let favoritesKey = "Samae.browser.favorites.v1"
    private let recentKey = "Samae.browser.recentDirectories.v1"
    private let maxFavorites = 30
    private let maxRecent = 20

    private init() {
        favorites = Self.cleaned(
            UserDefaults.standard.stringArray(forKey: "Samae.browser.favorites.v1") ?? [],
            maximum: 30)
        recentDirectories = Self.cleaned(
            UserDefaults.standard.stringArray(forKey:
                "Samae.browser.recentDirectories.v1") ?? [], maximum: 20)
    }

    private static func normalized(_ path: String) -> String? {
        guard path.hasPrefix("/"), path.utf8.count <= 4_096,
              !path.unicodeScalars.contains(where: { $0.value < 0x20 || $0.value == 0x7f })
        else { return nil }
        return (path as NSString).standardizingPath
    }

    private static func cleaned(_ paths: [String], maximum: Int) -> [String] {
        var seen = Set<String>()
        return paths.compactMap(normalized).filter { seen.insert($0).inserted }
            .prefix(maximum).map { $0 }
    }

    func isFavorite(_ path: String) -> Bool {
        guard let value = Self.normalized(path) else { return false }
        return favorites.contains(value)
    }

    func toggleFavorite(_ path: String) {
        guard let value = Self.normalized(path) else { return }
        if favorites.contains(value) {
            favorites.removeAll { $0 == value }
        } else {
            favorites.insert(value, at: 0)
            favorites = Array(favorites.prefix(maxFavorites))
        }
        defaults.set(favorites, forKey: favoritesKey)
    }

    func visitDirectory(_ path: String) {
        guard let value = Self.normalized(path) else { return }
        recentDirectories.removeAll { $0 == value }
        recentDirectories.insert(value, at: 0)
        recentDirectories = Array(recentDirectories.prefix(maxRecent))
        defaults.set(recentDirectories, forKey: recentKey)
    }

    func clearRecent() {
        recentDirectories = []
        defaults.removeObject(forKey: recentKey)
    }
}
