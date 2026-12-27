// SPDX-License-Identifier: GPL-3.0-only
//
// Read-only file browsing. Every operation uses Samae's existing access route
// and ordinary POSIX permissions. There is no root helper or write action.

import Darwin
import Foundation
import SwiftUI
import UIKit

private struct BrowserEntry: Identifiable, Hashable {
    enum Kind: Hashable { case directory, file, link, other }

    let path: String
    let name: String
    let kind: Kind
    let size: Int64

    var id: String { path }
    var symbol: String {
        switch kind {
        case .directory: return "folder.fill"
        case .file: return "doc.fill"
        case .link: return "link"
        case .other: return "questionmark.square"
        }
    }
}

private enum BrowserError: LocalizedError {
    case io(String)
    case unsupported(String)

    var errorDescription: String? {
        switch self {
        case .io(let text), .unsupported(let text): return text
        }
    }
}

private enum BrowserReader {
    static let maximumEntries = 20_000
    static let pageSize = 400
    static let maxPreviewBytes = 256 * 1024

    static func list(_ path: String, limit: Int)
        throws -> (entries: [BrowserEntry], hasMore: Bool, capped: Bool) {
        try Hotd0g.grant(path)
        var directory = stat()
        guard path.withCString({ lstat($0, &directory) }) == 0,
              directory.st_mode & mode_t(S_IFMT) == mode_t(S_IFDIR) else {
            throw BrowserError.unsupported("This location is not a directory or is a symbolic link.")
        }
        let listing = try FileDirectoryEntries.collect(path, maximum: maximumEntries)
        let sorted = listing.names.sorted {
            $0.localizedStandardCompare($1) == .orderedAscending
        }
        let capped = listing.hadMore
        var entries: [BrowserEntry] = []
        entries.reserveCapacity(min(sorted.count, maximumEntries))
        for name in sorted.prefix(maximumEntries) {
            let child = (path as NSString).appendingPathComponent(name)
            var info = stat()
            guard child.withCString({ lstat($0, &info) }) == 0 else { continue }
            let mode = info.st_mode & mode_t(S_IFMT)
            let kind: BrowserEntry.Kind
            switch mode {
            case mode_t(S_IFDIR): kind = .directory
            case mode_t(S_IFREG): kind = .file
            case mode_t(S_IFLNK): kind = .link
            default: kind = .other
            }
            entries.append(BrowserEntry(path: child, name: name, kind: kind,
                                        size: Int64(info.st_size)))
        }
        entries.sort {
            if ($0.kind == .directory) != ($1.kind == .directory) {
                return $0.kind == .directory
            }
            return $0.name.localizedStandardCompare($1.name) == .orderedAscending
        }
        let visibleCount = min(max(1, limit), entries.count)
        return (Array(entries.prefix(visibleCount)),
                entries.count > visibleCount, capped)
    }

    static func preview(_ path: String) throws -> String {
        let parent = (path as NSString).deletingLastPathComponent
        try Hotd0g.grant(parent)
        var before = stat()
        guard path.withCString({ lstat($0, &before) }) == 0,
              before.st_mode & mode_t(S_IFMT) == mode_t(S_IFREG) else {
            throw BrowserError.unsupported("Only regular files can be previewed; symbolic links are not followed.")
        }
        let fd = path.withCString { open($0, O_RDONLY | O_NOFOLLOW) }
        guard fd >= 0 else {
            throw BrowserError.io(String(cString: strerror(errno)))
        }
        defer { close(fd) }
        var info = stat()
        guard fstat(fd, &info) == 0,
              info.st_mode & mode_t(S_IFMT) == mode_t(S_IFREG),
              info.st_dev == before.st_dev, info.st_ino == before.st_ino else {
            throw BrowserError.unsupported("Only regular files can be previewed.")
        }
        guard info.st_size >= 0 else { throw BrowserError.unsupported("Invalid file size.") }
        let truncated = info.st_size > Int64(maxPreviewBytes)
        var bytes = Data(count: Int(min(info.st_size, Int64(maxPreviewBytes))))
        var readFailure: Int32?
        let count = bytes.withUnsafeMutableBytes { raw -> Int in
            guard let base = raw.baseAddress else { return 0 }
            var offset = 0
            while offset < raw.count {
                let amount = Darwin.read(fd, base.advanced(by: offset), raw.count - offset)
                if amount < 0 && errno == EINTR { continue }
                if amount < 0 { readFailure = errno; break }
                if amount <= 0 { break }
                offset += amount
            }
            return offset
        }
        if let readFailure {
            throw BrowserError.io(String(cString: strerror(readFailure)))
        }
        bytes.removeSubrange(count..<bytes.count)
        let note = truncated ? "Showing the first 256 KB of " +
            ByteCountFormatter.string(fromByteCount: Int64(info.st_size),
                                      countStyle: .file) + ".\n\n" : ""
        if !truncated, path.lowercased().hasSuffix(".plist"),
           let object = try? PropertyListSerialization.propertyList(
               from: bytes, options: [], format: nil),
           let xml = try? PropertyListSerialization.data(
               fromPropertyList: object, format: .xml, options: 0),
           let text = String(data: xml, encoding: .utf8) {
            return text
        }
        if let text = String(data: bytes, encoding: .utf8),
           !text.contains("\u{0000}") {
            return note + text
        }
        if bytes.count >= 2,
           (bytes[0] == 0xFF && bytes[1] == 0xFE ||
            bytes[0] == 0xFE && bytes[1] == 0xFF),
           let text = String(data: bytes, encoding: .utf16),
           !text.contains("\u{0000}") {
            return note + text
        }
        let prefix = Array(bytes.prefix(64 * 1024))
        let lines = stride(from: 0, to: prefix.count, by: 16).map { offset -> String in
            let chunk = Array(prefix[offset..<min(offset + 16, prefix.count)])
            let hex = chunk.map { String(format: "%02X", $0) }.joined(separator: " ")
            let ascii = chunk.map {
                (32...126).contains(Int($0)) ? Character(UnicodeScalar($0)) : Character(".")
            }
            return String(format: "%08X  ", UInt32(offset)) +
                hex.padding(toLength: 47, withPad: " ", startingAt: 0) +
                "  " + String(ascii)
        }
        return note + "Hex preview (first \(prefix.count) bytes):\n" +
            lines.joined(separator: "\n")
    }
}

struct FileBrowserTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject private var history = FileBrowserHistory.shared
    @State private var customPath = ""

    private let mobileLocations: [(name: String, path: String, icon: String)] = [
        ("Mobile Library", "/private/var/mobile/Library", "folder.fill"),
        ("App data containers", "/private/var/mobile/Containers/Data/Application", "square.grid.2x2.fill"),
        ("Shared app groups", ContainerLookup.appGroupRoot, "square.stack.3d.up.fill"),
        ("Mobile Media", "/private/var/mobile/Media", "photo.on.rectangle.angled"),
    ]
    private let advancedLocations: [(name: String, path: String, icon: String)] = [
        ("Device root", "/", "externaldrive.fill"),
        ("Installed app bundles", ContainerLookup.bundleRoot, "apps.iphone"),
    ]

    private var customTarget: String? {
        let trimmed = customPath.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.hasPrefix("/"), !trimmed.contains("\0") else { return nil }
        return (trimmed as NSString).standardizingPath
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "folder.fill", tint: .blue,
                             title: L("File Browser"),
                             detail: L("Browse files Samae can read on this device."))
            }
            .samaeBannerRow()
            if !history.favorites.isEmpty {
                Section(L("Favorite folders")) {
                    ForEach(history.favorites, id: \.self) { saved in
                        NavigationLink { BrowserDirectoryView(path: saved) } label: {
                            savedPathRow(saved, symbol: "star.fill")
                        }
                    }
                }
                .themedCard()
            }
            if !history.recentDirectories.isEmpty {
                Section {
                    ForEach(history.recentDirectories, id: \.self) { saved in
                        NavigationLink { BrowserDirectoryView(path: saved) } label: {
                            savedPathRow(saved, symbol: "clock")
                        }
                    }
                    Button(L("Clear recent folders")) { history.clearRecent() }
                } header: {
                    Text(L("Recent folders"))
                } footer: {
                    Text(L("Saved paths are checked again when opened; history does not grant file access."))
                }
                .themedCard()
            }
            Section {
                ForEach(Array(mobileLocations.enumerated()), id: \.offset) { _, location in
                    NavigationLink {
                        BrowserDirectoryView(path: location.path)
                    } label: {
                        Label(L(location.name), systemImage: location.icon)
                    }
                }
                NavigationLink {
                    BrowserDirectoryView(path: FileManager.default.urls(
                        for: .documentDirectory, in: .userDomainMask)[0].path)
                } label: {
                    Label(L("Samae Documents"), systemImage: "doc.text.fill")
                }
            } header: {
                Text(L("Locations"))
            } footer: {
                Text(L("Read-only browser. Files outside Samae's access and Unix permissions remain unavailable."))
            }
            .themedCard()
            Section {
                ForEach(Array(advancedLocations.enumerated()), id: \.offset) { _, location in
                    NavigationLink {
                        BrowserDirectoryView(path: location.path)
                    } label: {
                        Label(L(location.name), systemImage: location.icon)
                    }
                }
            } header: {
                Text(L("System locations"))
            } footer: {
                Text(L("System locations may start Terminus. Apply Animation Speed first after a restart if you plan to use it."))
            }
            .themedCard()
            Section {
                TextField(L("Absolute path"), text: $customPath)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                if let customTarget {
                    NavigationLink {
                        BrowserDirectoryView(path: customTarget)
                    } label: {
                        Label(L("Browse path"), systemImage: "arrow.right.circle")
                    }
                }
            } header: {
                Text(L("Open Path"))
            } footer: {
                Text(L("An arbitrary system path may start Terminus; browse mobile locations first if you want to keep Animation Speed available."))
            }
            .themedCard()
        }
        .navigationTitle(L("File Browser"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .task {
            await Task.detached(priority: .utility) {
                FileBrowserZIPExporter.cleanupStaleExports()
            }.value
        }
    }

    private func savedPathRow(_ path: String, symbol: String) -> some View {
        HStack(spacing: 10) {
            Image(systemName: symbol).frame(width: 24).foregroundStyle(.secondary)
            VStack(alignment: .leading, spacing: 2) {
                Text((path as NSString).lastPathComponent.isEmpty ? "/" :
                     (path as NSString).lastPathComponent)
                    .lineLimit(1)
                Text(path).font(.caption2.monospaced()).foregroundStyle(.secondary)
                    .lineLimit(2)
            }
        }
    }
}

private struct BrowserDirectoryView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @ObservedObject private var history = FileBrowserHistory.shared
    let path: String
    @State private var entries: [BrowserEntry] = []
    @State private var hasMore = false
    @State private var capped = false
    @State private var limit = BrowserReader.pageSize
    @State private var busy = true
    @State private var errorText: String?

    var body: some View {
        List {
            Section {
                Text(path).font(.caption.monospaced()).textSelection(.enabled)
            }
            .themedCard()
            if busy {
                Section { ProgressView(L("Loading…")) }.themedCard()
            } else if let errorText {
                ContentUnavailableView(L("Cannot open folder"), systemImage: "folder.badge.questionmark",
                                       description: Text(errorText))
                    .listRowBackground(Color.clear)
            } else {
                if capped {
                    Section { Text(L("This folder exceeds the 20,000-item safety limit.")) }
                        .themedCard()
                }
                Section {
                    NavigationLink {
                        FileDiskUsageView(path: path)
                    } label: {
                        Label(L("Disk Usage & Largest Files"), systemImage: "chart.bar.doc.horizontal")
                    }
                    BrowserZIPExportControl(path: path, title: L("Export folder as ZIP"))
                }
                .themedCard()
                Section {
                    ForEach(entries) { entry in
                        if entry.kind == .directory {
                            NavigationLink {
                                BrowserDirectoryView(path: entry.path)
                            } label: { row(entry) }
                        } else if entry.kind == .file {
                            NavigationLink {
                                BrowserFileView(path: entry.path, name: entry.name)
                            } label: { row(entry) }
                        } else {
                            row(entry)
                        }
                    }
                }
                .themedCard()
                if hasMore {
                    Section {
                        Button(L("Show more")) { limit += BrowserReader.pageSize }
                    }
                    .themedCard()
                }
            }
        }
        .navigationTitle((path as NSString).lastPathComponent.isEmpty ? "/" : (path as NSString).lastPathComponent)
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { history.toggleFavorite(path) } label: {
                    Image(systemName: history.isFavorite(path) ? "star.fill" : "star")
                }
                .accessibilityLabel(history.isFavorite(path) ?
                    L("Remove favorite") : L("Add favorite"))
            }
        }
        .task(id: "\(path):\(limit)") { await reload() }
        .refreshable { await reload() }
    }

    private func row(_ entry: BrowserEntry) -> some View {
        HStack(spacing: 10) {
            Image(systemName: entry.symbol)
                .foregroundStyle(entry.kind == .directory ? Color.blue : Color.secondary)
                .frame(width: 24)
            Text(entry.name).lineLimit(1)
            Spacer(minLength: 4)
            if entry.kind == .file {
                Text(ByteCountFormatter.string(fromByteCount: entry.size,
                                               countStyle: .file))
                    .font(.caption).foregroundStyle(.secondary)
            }
        }
    }

    @MainActor private func reload() async {
        busy = true
        errorText = nil
        let visibleLimit = limit
        let result: Result<(entries: [BrowserEntry], hasMore: Bool, capped: Bool), Error> =
            await Task.detached(priority: .userInitiated) {
                do { return .success(try BrowserReader.list(path, limit: visibleLimit)) }
                catch { return .failure(error) }
            }.value
        switch result {
        case .success(let value):
            entries = value.entries
            hasMore = value.hasMore
            capped = value.capped
            history.visitDirectory(path)
        case .failure(let error):
            entries = []
            hasMore = false
            errorText = error.localizedDescription
        }
        busy = false
    }
}

private struct BrowserFileView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    let path: String
    let name: String
    @State private var content: String?
    @State private var errorText: String?

    private var isSQLiteCandidate: Bool {
        ["db", "db3", "sqlite", "sqlite3"].contains(
            (name as NSString).pathExtension.lowercased())
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(path).font(.caption.monospaced()).foregroundStyle(.secondary)
                    .textSelection(.enabled)
                if isSQLiteCandidate {
                    NavigationLink {
                        FileSQLiteViewer(path: path)
                    } label: {
                        Label(L("Browse SQLite tables"), systemImage: "tablecells")
                    }
                    .buttonStyle(.bordered)
                }
                BrowserZIPExportControl(path: path, title: L("Export file as ZIP"))
                if let content {
                    Text(content).font(.system(.caption, design: .monospaced))
                        .textSelection(.enabled)
                } else if let errorText {
                    Text(errorText).foregroundStyle(.secondary)
                } else {
                    ProgressView(L("Loading…"))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .navigationTitle(name)
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .task(id: path) {
            let result: Result<String, Error> =
                await Task.detached(priority: .userInitiated) {
                    do { return .success(try BrowserReader.preview(path)) }
                    catch { return .failure(error) }
                }.value
            switch result {
            case .success(let text): content = text
            case .failure(let error): errorText = error.localizedDescription
            }
        }
    }
}

private struct BrowserZIPShareSheet: UIViewControllerRepresentable {
    let archive: FileBrowserZIPExport

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(
            activityItems: [archive.url], applicationActivities: nil)
        controller.completionWithItemsHandler = { _, _, _, _ in
            archive.cleanUp()
        }
        return controller
    }

    func updateUIViewController(_ controller: UIActivityViewController,
                                context: Context) {}
}

private struct BrowserZIPExportControl: View {
    let path: String
    let title: String
    @State private var exporting = false
    @State private var operation: Task<FileBrowserZIPExport, Error>?
    @State private var archive: FileBrowserZIPExport?
    @State private var message: String?
    @State private var visible = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button { start() } label: {
                Label(title, systemImage: "square.and.arrow.up")
            }
            .disabled(exporting)
            if exporting {
                HStack {
                    ProgressView()
                    Text(L("Preparing a bounded ZIP copy…"))
                        .font(.footnote).foregroundStyle(.secondary)
                    Spacer(minLength: 4)
                    Button(L("Cancel")) { operation?.cancel() }
                }
            }
        }
        .sheet(item: $archive) { value in
            BrowserZIPShareSheet(archive: value)
        }
        .alert(L("ZIP Export"), isPresented: Binding(
            get: { message != nil },
            set: { if !$0 { message = nil } }
        )) {
            Button(L("OK")) { message = nil }
        } message: {
            Text(message ?? "")
        }
        .onAppear { visible = true }
        .onDisappear {
            visible = false
            operation?.cancel()
        }
    }

    @MainActor private func start() {
        guard !exporting else { return }
        exporting = true
        let source = path
        let work = Task.detached(priority: .utility) {
            try await FileBrowserZIPExporter.makeArchive(of: source)
        }
        operation = work
        Task {
            let result = await work.result
            operation = nil
            exporting = false
            switch result {
            case .success(let value):
                if visible { archive = value }
                else { value.cleanUp() }
            case .failure(let error):
                if !(error is CancellationError) && visible {
                    message = error.localizedDescription
                }
            }
        }
    }
}

private struct FileDiskUsageView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    let path: String
    @State private var report: FileUsageReport?
    @State private var errorText: String?
    @State private var scanning = false
    @State private var scanTask: Task<FileUsageReport, Error>?

    var body: some View {
        List {
            Section {
                Text(path).font(.caption.monospaced()).textSelection(.enabled)
                Text(L("Logical file sizes are estimates. APFS clones and hard links may share storage."))
                    .font(.caption).foregroundStyle(.secondary)
            }
            .themedCard()

            if scanning {
                Section {
                    ProgressView(L("Scanning files…"))
                    Button(L("Cancel")) { scanTask?.cancel() }
                } footer: {
                    Text(L("Stops after 50,000 entries or 48 directory levels."))
                }
                .themedCard()
            } else if let errorText {
                ContentUnavailableView(L("Could not scan folder"),
                                       systemImage: "exclamationmark.triangle",
                                       description: Text(errorText))
                    .listRowBackground(Color.clear)
            } else if let report {
                Section(L("Summary")) {
                    LabeledContent(L("Logical size"), value: bytes(report.logicalBytes))
                    LabeledContent(L("Entries checked"), value: "\(report.scannedCount)")
                    LabeledContent(L("Files"), value: "\(report.fileCount)")
                    LabeledContent(L("Folders"), value: "\(report.directoryCount)")
                    if report.inaccessibleCount > 0 {
                        LabeledContent(L("Unavailable entries"),
                                       value: "\(report.inaccessibleCount)")
                    }
                    if report.skippedLinkCount > 0 {
                        LabeledContent(L("Symlinks skipped"),
                                       value: "\(report.skippedLinkCount)")
                    }
                    if report.truncated {
                        Label(L("Scan stopped at its safety limit; totals are partial."),
                              systemImage: "exclamationmark.triangle")
                            .font(.footnote).foregroundStyle(.orange)
                    }
                }
                .themedCard()

                if !report.topLevel.isEmpty {
                    Section(L("Largest items here")) {
                        ForEach(report.topLevel.prefix(30)) { item in
                            usageRow(item, showPath: false)
                        }
                    }
                    .themedCard()
                }
                if !report.largestFiles.isEmpty {
                    Section(L("Largest files below this folder")) {
                        ForEach(report.largestFiles) { item in
                            NavigationLink {
                                BrowserFileView(path: item.path, name: item.name)
                            } label: { usageRow(item, showPath: true) }
                        }
                    }
                    .themedCard()
                }
            }
        }
        .navigationTitle(L("Disk Usage"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(L("Scan"), systemImage: "arrow.clockwise") { startScan() }
                    .disabled(scanning)
            }
        }
        .task {
            await MainActor.run {
                if report == nil && !scanning { startScan() }
            }
        }
        .onDisappear { scanTask?.cancel() }
    }

    private func bytes(_ value: Int64) -> String {
        ByteCountFormatter.string(fromByteCount: value, countStyle: .file)
    }

    private func usageRow(_ item: FileUsageItem, showPath: Bool) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            HStack {
                Text(item.name).lineLimit(1)
                Spacer(minLength: 8)
                Text(bytes(item.bytes)).font(.caption.monospacedDigit())
                    .foregroundStyle(.secondary)
            }
            if showPath {
                Text(item.path).font(.caption2.monospaced())
                    .foregroundStyle(.secondary).lineLimit(2)
            }
        }
    }

    @MainActor private func startScan() {
        guard !scanning else { return }
        scanning = true
        errorText = nil
        let target = path
        let work = Task.detached(priority: .utility) {
            try await FileDiskUsage.scan(target)
        }
        scanTask = work
        Task {
            do {
                report = try await work.value
            } catch is CancellationError {
                errorText = L("Scan cancelled.")
            } catch {
                errorText = error.localizedDescription
            }
            scanning = false
            scanTask = nil
        }
    }
}
