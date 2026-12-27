// SPDX-License-Identifier: GPL-3.0-only
//
//  CleanerStore.swift
//  Frees disk space by emptying per-app caches (Library/Caches + tmp) and the
//  system Logs folder. Sizes are measured before deletion so the UI can show
//  how much each item will free. All access goes through hotd0g.
//

import Foundation
import Darwin

/// Which container family a cache belongs to.
enum CacheKind: String, CaseIterable {
    case appData, appGroups, extensions

    var title: String {
        switch self {
        case .appData: return L("App Data")
        case .appGroups: return L("App Groups")
        case .extensions: return L("Extensions")
        }
    }
    var root: String {
        switch self {
        case .appData: return "/private/var/mobile/Containers/Data/Application"
        case .appGroups: return "/private/var/mobile/Containers/Shared/AppGroup"
        case .extensions: return "/private/var/mobile/Containers/Data/PluginKitPlugin"
        }
    }
    func targets(_ container: String) -> [String] {
        switch self {
        case .appData, .extensions: return [container + "/Library/Caches", container + "/tmp"]
        case .appGroups: return [container + "/Library/Caches"]
        }
    }
}

struct AppCacheItem: Identifiable {
    let kind: CacheKind
    let bundleID: String
    let displayName: String
    let container: String
    let bytes: Int64
    var id: String { container }
}

enum CleanerStore {
    static let logsPath = "/private/var/mobile/Library/Logs"
    private static let fm = FileManager.default
    private static let minReported: Int64 = 64 * 1024   // skip tiny caches, like WQCache

    // MARK: - Sizing

    /// Total size of the regular files under `path` (recursive). The caller is
    /// responsible for granting access first (one grant covers the subtree).
    static func directorySize(_ path: String) -> Int64 {
        guard let en = fm.enumerator(atPath: path) else { return 0 }
        var total: Int64 = 0
        for case let sub as String in en {
            let full = path + "/" + sub
            var st = stat()
            if lstat(full, &st) == 0, (st.st_mode & S_IFMT) == S_IFREG {
                total += Int64(st.st_size)
            }
        }
        return total
    }

    /// The app bundle id a data container belongs to. First the container's own
    /// recorded identity read straight from disk (authoritative, and works even
    /// for apps LaunchServices doesn\'t list); then the app\'s own
    /// `Library/Preferences/<bundleid>.plist` matched against installed ids, then
    /// the longest non-Apple reverse-DNS plist name. The caller grants the
    /// container first, so the on-disk reads succeed here.
    static func bundleID(forContainer path: String, known: Set<String>,
                         lsContainers: [String: String] = [:]) -> String? {
        if let id = containerIdentity(path) { return id }
        if let id = lsContainers[normalizedContainerPath(path)] { return id }
        let prefs = path + "/Library/Preferences"
        if let names = try? fm.contentsOfDirectory(atPath: prefs) {
            let stems = names.filter { $0.hasSuffix(".plist") }.map { String($0.dropLast(6)) }
            if let hit = stems.first(where: { known.contains($0) }) { return hit }
            if let guess = stems.filter({ $0.contains(".") && !$0.hasPrefix("com.apple.") })
                                .max(by: { $0.count < $1.count }) { return guess }
        }
        return nil
    }

    private static func normalizedContainerPath(_ path: String) -> String {
        var p = path
        while p.count > 1 && p.hasSuffix("/") { p.removeLast() }
        if p.hasPrefix("/var/") { p = "/private" + p }
        return p
    }

    /// The bundle id a data container records for itself: the container metadata
    /// plist (`MCMMetadataIdentifier`), then the `containermanager.identity`
    /// xattr. Both name the owning app directly, so a UUID-only container still
    /// resolves. Requires the container to have been granted already.
    private static func containerIdentity(_ path: String) -> String? {
        ContainerLookup.identity(of: path)
    }

    // MARK: - Scanning

    /// Every container with a non-trivial cache, grouped by kind, largest first.
    // MARK: - Friendly naming

    /// Pulls the first reverse-DNS run out of a messy preference/group domain and
    /// strips wrapper prefixes (group., FBPreferencesKit_). Returns nil if there
    /// is no reverse-DNS token (e.g. a bare UUID-named plist).
    private static func normalizedBundleID(_ raw: String) -> String? {
        var t = raw
        if t.hasPrefix("group.") { t = String(t.dropFirst(6)) }
        if let r = t.range(of: "FBPreferencesKit_") { t = String(t[r.upperBound...]) }
        let pattern = "[A-Za-z][A-Za-z0-9_-]*(?:[.][A-Za-z0-9_@-]+)+"
        guard let re = try? NSRegularExpression(pattern: pattern) else { return nil }
        let range = NSRange(t.startIndex..., in: t)
        guard let m = re.firstMatch(in: t, options: [], range: range),
              let rr = Range(m.range, in: t) else { return nil }
        return String(t[rr])
    }

    /// Display name for a container from its recorded bundle id: the exact id
    /// (then longer→vendor prefixes) against the LaunchServices store names.
    /// Extensions and app groups keep their own label instead of looking like
    /// duplicate app rows.
    static func resolveName(rawID: String?, uuid: String, kind: CacheKind,
                            lsNames: [String: String]) -> String {
        guard let raw = rawID, let norm = normalizedBundleID(raw) else {
            switch kind {
            case .appGroups: return "Group " + uuid.prefix(8)
            case .extensions: return "Extension " + uuid.prefix(8)
            case .appData: return "App " + uuid.prefix(8)
            }
        }
        let isGroup = raw.hasPrefix("group.") || raw.hasPrefix("systemgroup.")
        let labels = norm.split(separator: ".").map(String.init)
        var depth = labels.count
        var matched: (name: String, depth: Int)?
        while depth >= 2 {
            let prefix = labels.prefix(depth).joined(separator: ".")
            if let n = lsNames[prefix], !n.isEmpty {
                matched = (n, depth)
                break
            }
            depth -= 1
        }
        if let matched {
            if isGroup { return matched.name + " (" + L("App Group") + ")" }
            if matched.depth < labels.count {
                let suffix = extensionLabel(Array(labels.dropFirst(matched.depth)))
                if !suffix.isEmpty { return matched.name + " – " + suffix }
            }
            return matched.name
        }
        if isGroup { return raw }
        // Extensions whose parent app is absent from the name table still get
        // the parent-id fallback; the raw bundle id stays in the row detail.
        return IconThemeStore.friendlyName(for: norm)
    }

    /// "NotificationServiceExtension" -> "Notification Service"; "widget" ->
    /// "Widget". This mirrors WQ Files' parent-label fallback without showing
    /// an extension's raw class-like suffix.
    private static func extensionLabel(_ parts: [String]) -> String {
        guard let last = parts.last, !last.isEmpty else { return "" }
        var value = last
        if value.hasSuffix("Extension"), value.count > "Extension".count {
            value = String(value.dropLast("Extension".count))
        }
        value = value.replacingOccurrences(of: "_", with: " ")
        var spaced = ""
        for (index, ch) in value.enumerated() {
            if index > 0 && ch.isUppercase { spaced.append(" ") }
            spaced.append(ch)
        }
        spaced = spaced.trimmingCharacters(in: .whitespacesAndNewlines)
        if spaced.isEmpty { spaced = last }
        return String(spaced.prefix(1)).uppercased() + String(spaced.dropFirst())
    }

    static func scanAppCaches(progress: (Int, Int) -> Void = { _, _ in },
                              log: (String) -> Void = { SamaeLog.shared.append("[cleaner] " + $0) }) -> [AppCacheItem] {
        let lsNames = AppCatalog.nameByBundleID()
        let lsContainers = AppCatalog.containerBundleIDs()
        let known = Set(IconThemeStore.displayNameMap().keys).union(lsNames.keys)
        log("LaunchServices store: \(lsNames.count) app name(s)")

        // Grant the Containers parent once: a single subtree grant covers
        // Data/Application, Shared/AppGroup and Data/PluginKitPlugin, which the
        // deeper per-root inode walk can miss.
        try? Hotd0g.grant("/private/var/mobile/Containers")

        // Pre-list every container first so the total is known up front and the
        // caller can show a determinate progress bar.
        var plan: [(kind: CacheKind, uuid: String)] = []
        for kind in CacheKind.allCases {
            try? Hotd0g.grant(kind.root)
            guard let uuids = try? fm.contentsOfDirectory(atPath: kind.root) else {
                log("\(kind.rawValue): could not list \(kind.root)"); continue
            }
            log("\(kind.rawValue): \(uuids.count) containers")
            for uuid in uuids { plan.append((kind, uuid)) }
        }
        let total = plan.count
        var done = 0
        progress(done, total)

        let ownHome = normalizedContainerPath(NSHomeDirectory())
        let ownGroup = Hotd0g.appGroupRoot.map(normalizedContainerPath)
        var items: [AppCacheItem] = []
        for entry in plan {
            let kind = entry.kind
            let container = kind.root + "/" + entry.uuid
            try? Hotd0g.grant(container)   // one grant covers the subtree
            let normalized = normalizedContainerPath(container)
            if normalized == ownHome || (ownGroup != nil && normalized == ownGroup!) {
                log("\(kind.rawValue): skipping own container \(entry.uuid)")
                done += 1
                progress(done, total)
                continue
            }
            // WQ Files refuses containers that are symlinks or have unsafe
            // ancestry. At least never follow a symlinked container root.
            var containerStat = stat()
            if lstat(container, &containerStat) != 0 || (containerStat.st_mode & S_IFMT) != S_IFDIR {
                log("\(kind.rawValue): skipping non-directory container \(entry.uuid)")
                done += 1
                progress(done, total)
                continue
            }
            let bytes = kind.targets(container).reduce(0) { $0 + directorySize($1) }
            done += 1
            progress(done, total)
            guard bytes >= minReported else { continue }
            let rawID = bundleID(forContainer: container, known: known, lsContainers: lsContainers)
                ?? lsContainers[normalized]
            let name = resolveName(rawID: rawID, uuid: entry.uuid, kind: kind, lsNames: lsNames)
            items.append(AppCacheItem(kind: kind, bundleID: rawID ?? entry.uuid,
                                      displayName: name, container: container, bytes: bytes))
        }
        log("found \(items.count) item(s) with cache ≥ 64 KB")
        return items.sorted { $0.bytes > $1.bytes }
    }

    static func logsSize() -> Int64 {
        try? Hotd0g.grant(logsPath)
        return directorySize(logsPath)
    }

    // MARK: - Cleaning

    /// Empties one app's cache/tmp. Returns bytes freed (its measured size).
    @discardableResult
    static func cleanAppCache(_ item: AppCacheItem) -> Int64 {
        try? Hotd0g.grant(item.container)
        let targets = item.kind.targets(item.container)
        let before = targets.reduce(0) { $0 + directorySize($1) }
        for target in targets { purgeContents(target) }
        return before
    }

    /// Empties the system Logs folder. Returns bytes freed.
    @discardableResult
    static func cleanLogs() -> Int64 {
        try? Hotd0g.grant(logsPath)
        let before = directorySize(logsPath)
        purgeContents(logsPath)
        return before
    }

    // MARK: - Deletion helpers

    /// Removes everything inside `dir` but keeps `dir` itself.
    private static func purgeContents(_ dir: String) {
        try? Hotd0g.grant(dir)
        var st = stat()
        guard lstat(dir, &st) == 0, (st.st_mode & S_IFMT) == S_IFDIR else { return }
        guard let children = try? fm.contentsOfDirectory(atPath: dir) else { return }
        for child in children { removeTree(dir + "/" + child) }
    }

    /// Recursively removes a file or directory. Uses direct unlink/rmdir — the
    /// consumed sandbox extension is process-wide, so these see the access the
    /// shim's own writes do, which FileManager does not always get.
    private static func removeTree(_ path: String) {
        var st = stat()
        guard lstat(path, &st) == 0 else { return }
        if (st.st_mode & S_IFMT) == S_IFDIR {
            try? Hotd0g.grant(path)
            if let kids = try? fm.contentsOfDirectory(atPath: path) {
                for k in kids { removeTree(path + "/" + k) }
            }
            if rmdir(path) != 0 { try? fm.removeItem(atPath: path) }
        } else {
            if unlink(path) != 0 { try? Hotd0g.remove(path) }
        }
    }
}
