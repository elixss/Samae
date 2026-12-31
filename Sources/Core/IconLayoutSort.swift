// SPDX-License-Identifier: GPL-3.0-only
//
//  IconLayoutSort.swift
//  Home Screen page sorting. Reorders only the top-level `iconLists` slots.
//  The dock (`buttonBar`), folder contents, `ignored` list and widgets/today
//  are never touched — folders are kept intact and sorted as single items.
//
import Foundation

extension IconLayout {
    enum SortMode: String, CaseIterable, Identifiable {
        case nameAsc
        case nameDesc
        case appleFirst
        case firstLetter
        case iconColor
        var id: String { rawValue }
    }

    /// Fallback display name derived from a bundle identifier's last component.
    static func prettyName(_ bundleID: String) -> String {
        let last = bundleID.split(separator: ".").last.map(String.init) ?? bundleID
        guard let first = last.first else { return bundleID }
        return first.uppercased() + last.dropFirst()
    }

    static func slotName(_ slot: Any, names: [String: String]) -> String {
        if let id = slot as? String { return names[id] ?? prettyName(id) }
        if let folder = slot as? Layout, let n = folder["displayName"] as? String { return n }
        return ""
    }

    static func slotIsFolder(_ slot: Any) -> Bool {
        (slot as? Layout)?["listType"] as? String == "folder"
    }

    static func slotIsApple(_ slot: Any) -> Bool {
        if let id = slot as? String { return id.hasPrefix("com.apple.") }
        return false
    }

    /// Returns a copy of `layout` whose top-level pages are reordered per `mode`.
    static func sorted(_ layout: Layout, mode: SortMode, names: [String: String]) -> Layout {
        guard let rawPages = layout["iconLists"] as? [Any] else { return layout }
        var pageSizes: [Int] = []
        var slots: [Any] = []
        for p in rawPages {
            let page = (p as? [Any]) ?? []
            pageSizes.append(page.count)
            slots.append(contentsOf: page)
        }

        let ordered: [Any]
        var preserveShape = true
        switch mode {
        case .nameAsc:
            ordered = byName(slots, names: names, ascending: true)
        case .nameDesc:
            ordered = byName(slots, names: names, ascending: false)
        case .appleFirst:
            let apple = byName(slots.filter { slotIsApple($0) }, names: names, ascending: true)
            let rest = byName(slots.filter { !slotIsApple($0) }, names: names, ascending: true)
            ordered = apple + rest
        case .firstLetter:
            ordered = groupByFirstLetter(slots, names: names)
            preserveShape = false
        case .iconColor:
            ordered = byIconColor(slots, names: names)
        }

        var out = layout
        out["iconLists"] = paginate(ordered, originalSizes: pageSizes, preserveShape: preserveShape)
        return out
    }

    // MARK: - Ordering

    /// Stable sort by display name (case- and diacritic-insensitive).
    private static func byName(_ slots: [Any], names: [String: String], ascending: Bool) -> [Any] {
        slots.enumerated().sorted { a, b in
            let na = slotName(a.element, names: names)
            let nb = slotName(b.element, names: names)
            let r = na.compare(nb, options: [.caseInsensitive, .diacriticInsensitive])
            if r == .orderedSame { return a.offset < b.offset }
            return ascending ? (r == .orderedAscending) : (r == .orderedDescending)
        }.map { $0.element }
    }

    /// Loose apps are ordered by their icon colour; folders and other
    /// non-app slots stay intact and follow in name order.
    private static func byIconColor(_ slots: [Any], names: [String: String]) -> [Any] {
        let apps = slots.filter { $0 is String }
        let other = slots.filter { !($0 is String) }
        SamaeTerminusIconColorIndex.warmUp(apps.compactMap { $0 as? String })
        let sortedApps = apps.enumerated().sorted { a, b in
            let ia = a.element as? String ?? ""
            let ib = b.element as? String ?? ""
            if ia == ib { return a.offset < b.offset }
            return SamaeTerminusIconColorIndex.less(ia, ib)
        }.map { $0.element }
        return sortedApps + byName(other, names: names, ascending: true)
    }

    /// Loose apps are grouped into new letter folders; existing folders are kept
    /// intact. Letter folders and surviving folders are then ordered by name.
    private static func groupByFirstLetter(_ slots: [Any], names: [String: String]) -> [Any] {
        let existingFolders = slots.filter { slotIsFolder($0) }
        let apps = slots.filter { !slotIsFolder($0) }

        var buckets: [String: [Any]] = [:]
        for app in byName(apps, names: names, ascending: true) {
            let name = slotName(app, names: names)
            let key: String
            if let c = name.first, c.isLetter {
                key = String(c).uppercased()
            } else {
                key = "#"
            }
            buckets[key, default: []].append(app)
        }

        var letterFolders: [Any] = []
        for key in buckets.keys.sorted() {
            letterFolders.append(makeFolder(name: key, apps: buckets[key] ?? []))
        }
        let keptFolders = byName(existingFolders, names: names, ascending: true)
        return byName(letterFolders + keptFolders, names: names, ascending: true)
    }

    /// Builds a folder slot, chunking its contents into inner pages of 9.
    private static func makeFolder(name: String, apps: [Any]) -> Layout {
        var innerPages: [[Any]] = []
        var i = 0
        while i < apps.count {
            innerPages.append(Array(apps[i..<min(i + 9, apps.count)]))
            i += 9
        }
        if innerPages.isEmpty { innerPages = [[]] }
        let listIDs = innerPages.map { _ in UUID().uuidString }
        return [
            "listType": "folder",
            "displayName": name,
            "defaultDisplayName": name,
            "uniqueIdentifier": UUID().uuidString,
            "listUniqueIdentifiers": listIDs,
            "iconLists": innerPages,
        ]
    }

    // MARK: - Pagination

    /// Keeps the original per-page item counts when the total is unchanged
    /// (name sorts); otherwise chunks by the largest original page size.
    private static func paginate(_ slots: [Any], originalSizes: [Int], preserveShape: Bool) -> [[Any]] {
        if preserveShape, !originalSizes.isEmpty, originalSizes.reduce(0, +) == slots.count {
            var out: [[Any]] = []
            var idx = 0
            for size in originalSizes {
                out.append(Array(slots[idx..<idx + size]))
                idx += size
            }
            return out
        }
        let cap = max(originalSizes.max() ?? 0, 1)
        var out: [[Any]] = []
        var i = 0
        while i < slots.count {
            out.append(Array(slots[i..<min(i + cap, slots.count)]))
            i += cap
        }
        return out.isEmpty ? [[]] : out
    }
}
