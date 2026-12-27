// SPDX-License-Identifier: GPL-3.0-only
import Combine
import Foundation
import ZIPFoundation

/// Decodes dialer ("TelephonyUI") key artwork from a .passthm / ZIP archive or a
/// plain folder of images, into per-key Light and Dark layers.
///
/// TelephonyUI files are named `<reg>-<key>-<letters>--mask.png` (light),
/// `--white.png` (dark), `-hi-mask.png` / `-hi-white.png` (the bold variants).
/// `<reg>` is a device-specific prefix we ignore; the stable middle (`-1-`,
/// `-2-A B C`, `-*-`, `-0-+`, `-#-`) is `DialerKey.token`, so a file is matched
/// to a key by that suffix after the variant tail is stripped. Plain
/// one-image-per-digit themes (passcode-style `…-0-….png`) are also accepted and
/// treated as the light layer, so the same importer handles both kinds.
enum DialerThemeImport {
    private static let mb = 1_048_576

    struct Result: Sendable {
        var light: [String: Data] = [:]
        var dark: [String: Data] = [:]
        var isEmpty: Bool { light.isEmpty && dark.isEmpty }
    }

    private enum Layer { case light, dark }

    /// Classify one file component → (dialer key id, layer, isBold) or nil.
    private static func classify(_ component: String) -> (key: String, layer: Layer, bold: Bool)? {
        let ns = component as NSString
        guard ["png", "jpg", "jpeg"].contains(ns.pathExtension.lowercased()) else { return nil }
        var stem = ns.deletingPathExtension
        guard !stem.hasPrefix("._"), stem != ".DS_Store" else { return nil }
        // Drop a trailing scale marker such as @2x / @3x.
        if let at = stem.range(of: "@", options: .backwards) {
            let tail = stem[at.upperBound...]
            if tail.hasSuffix("x"), tail.dropLast().allSatisfy(\.isNumber) {
                stem = String(stem[..<at.lowerBound])
            }
        }
        let layer: Layer, bold: Bool
        if stem.hasSuffix("-hi-white") { layer = .dark; bold = true; stem.removeLast("-hi-white".count) }
        else if stem.hasSuffix("-hi-mask") { layer = .light; bold = true; stem.removeLast("-hi-mask".count) }
        else if stem.hasSuffix("--white") { layer = .dark; bold = false; stem.removeLast("--white".count) }
        else if stem.hasSuffix("--mask") { layer = .light; bold = false; stem.removeLast("--mask".count) }
        else {
            // No TelephonyUI variant suffix: accept a plain digit theme as light art.
            if let d = digit(in: component) { return (String(d), .light, false) }
            return nil
        }
        for key in DialerThemeStore.keys where stem.hasSuffix(key.token) {
            return (key.id, layer, bold)
        }
        return nil
    }

    /// A single digit 0–9 taken from a passcode-style name (`0`, `0@2x`, `en-0`, `en-0-foo`).
    private static func digit(in component: String) -> Int? {
        var stem = (component as NSString).deletingPathExtension
        if let at = stem.range(of: "@", options: .backwards) { stem = String(stem[..<at.lowerBound]) }
        let parts = stem.split(separator: "-", omittingEmptySubsequences: false)
        let token = parts.count > 1 ? parts[1] : (parts.first ?? "")
        guard token.count == 1, let value = Int(token), (0...9).contains(value) else { return nil }
        return value
    }

    /// Whether a newly seen file should replace what we already hold for a key/layer:
    /// take it if nothing is stored yet, or if it is a normal glyph replacing a bold one.
    private static func shouldTake(_ existing: (bold: Bool, data: Data)?, _ bold: Bool) -> Bool {
        guard let existing else { return true }
        return existing.bold && !bold
    }

    /// The caller holds any security scope while this runs.
    static func load(_ url: URL) throws -> Result {
        var isDir: ObjCBool = false
        guard FileManager.default.fileExists(atPath: url.path, isDirectory: &isDir) else {
            throw DesignError.dialerTheme
        }
        return isDir.boolValue ? try decode(folder: url) : try decode(archive: ThemeImages.readArchive(from: url))
    }

    static func decode(archive bytes: Data) throws -> Result {
        guard bytes.count <= 16 * mb else { throw DesignError.size }
        guard let zip = try? Archive(data: bytes, accessMode: .read, pathEncoding: nil) else {
            throw DesignError.dialerTheme
        }
        var light: [String: (bold: Bool, data: Data)] = [:]
        var dark: [String: (bold: Bool, data: Data)] = [:]
        var remaining = 24 * mb
        var seen = 0
        for entry in zip {
            seen += 1
            guard seen <= 1024 else { throw DesignError.size }
            guard entry.type == .file, !entry.path.hasPrefix("__MACOSX/") else { continue }
            let last = (entry.path as NSString).lastPathComponent
            guard let hit = classify(last) else { continue }
            let existing = hit.layer == .light ? light[hit.key] : dark[hit.key]
            if !shouldTake(existing, hit.bold) { continue }
            guard entry.uncompressedSize <= UInt64(min(remaining, 4 * mb)) else { throw DesignError.size }
            var data = Data()
            let checksum = try zip.extract(entry) { chunk in
                guard data.count + chunk.count <= Int(entry.uncompressedSize) else { throw DesignError.size }
                data.append(chunk)
            }
            guard checksum == entry.checksum, data.count == Int(entry.uncompressedSize) else {
                throw DesignError.dialerTheme
            }
            remaining -= data.count
            let thumb = try ThemeImages.thumbnail(data)
            if hit.layer == .light { light[hit.key] = (hit.bold, thumb) } else { dark[hit.key] = (hit.bold, thumb) }
        }
        let result = Result(light: light.mapValues(\.data), dark: dark.mapValues(\.data))
        guard !result.isEmpty else { throw DesignError.dialerTheme }
        return result
    }

    static func decode(folder url: URL) throws -> Result {
        let fm = FileManager.default
        let wanted: [URLResourceKey] = [.isRegularFileKey, .isDirectoryKey, .fileSizeKey]
        guard let walker = fm.enumerator(at: url, includingPropertiesForKeys: wanted,
                                         options: [.skipsHiddenFiles]) else { throw DesignError.dialerTheme }
        var light: [String: (bold: Bool, data: Data)] = [:]
        var dark: [String: (bold: Bool, data: Data)] = [:]
        var remaining = 24 * mb
        var seen = 0
        for case let file as URL in walker {
            seen += 1
            guard seen <= 4096 else { throw DesignError.size }
            let values = try? file.resourceValues(forKeys: Set(wanted))
            if values?.isDirectory == true {
                if file.lastPathComponent == "__MACOSX" { walker.skipDescendants() }
                continue
            }
            guard values?.isRegularFile == true, let hit = classify(file.lastPathComponent) else { continue }
            let existing = hit.layer == .light ? light[hit.key] : dark[hit.key]
            if !shouldTake(existing, hit.bold) { continue }
            let size = values?.fileSize ?? 0
            guard size > 0 else { continue }
            guard size <= min(remaining, 4 * mb) else { throw DesignError.size }
            let data = try ThemeImages.read(file, limit: 4 * mb)
            remaining -= data.count
            let thumb = try ThemeImages.thumbnail(data)
            if hit.layer == .light { light[hit.key] = (hit.bold, thumb) } else { dark[hit.key] = (hit.bold, thumb) }
        }
        let result = Result(light: light.mapValues(\.data), dark: dark.mapValues(\.data))
        guard !result.isEmpty else { throw DesignError.dialerTheme }
        return result
    }
}

/// Owns a dialer-theme import independently of SwiftUI's sheet value and dismissal
/// timing. Mirrors the passcode importer's careful concurrency, but loads from a
/// file *or* a folder and returns per-key Light and Dark layers.
@MainActor
final class DialerThemeImportSession: ObservableObject {
    enum Phase: String { case idle, choosing, reading, succeeded, cancelled, failed }

    struct Presentation: Identifiable { let id: UUID }

    struct Output {
        let id: UUID
        let filename: String
        let title: String
        let light: [String: Data]
        let dark: [String: Data]
    }

    typealias Loader = @Sendable (URL) throws -> DialerThemeImport.Result

    @Published var presentation: Presentation?
    @Published private(set) var phase: Phase = .idle
    @Published private(set) var filename = ""
    @Published private(set) var failureMessage = ""
    @Published private(set) var output: Output?

    private var attempt = UUID()
    private var acknowledged: UUID?
    private var dismissedWithoutSelection = false
    private var work: Task<Void, Never>?
    private let load: Loader
    private let log: @MainActor (String) -> Void

    init(load: @escaping Loader = { try DialerThemeImport.load($0) },
         log: @escaping @MainActor (String) -> Void = { _ in }) {
        self.load = load
        self.log = log
    }

    var isWorking: Bool { phase == .reading }
    var isBusy: Bool { phase == .choosing || isWorking }

    @discardableResult
    func present(diagnosticContext: String = "") -> UUID? {
        guard !isBusy else { return nil }
        reset()
        phase = .choosing
        presentation = Presentation(id: attempt)
        log("dialer picker presented \(diagnosticContext)")
        return attempt
    }

    /// Import a file already on disk (e.g. downloaded from a repo), with no picker.
    @discardableResult
    func importDownloaded(_ url: URL, diagnosticContext: String = "") -> Task<Void, Never>? {
        guard !isBusy else { return nil }
        reset()
        phase = .choosing
        log("dialer direct import \(diagnosticContext)")
        return select([url], attempt: attempt)
    }

    @discardableResult
    func select(_ urls: [URL], attempt id: UUID) -> Task<Void, Never>? {
        guard id == attempt,
              phase == .choosing || (phase == .cancelled && dismissedWithoutSelection) else {
            log("ignored duplicate or stale selection"); return nil
        }
        dismissedWithoutSelection = false
        phase = .reading
        guard urls.count == 1, let url = urls.first else { fail(DesignError.dialerTheme, attempt: id); return nil }
        filename = Self.displayName(url.lastPathComponent, limit: 128)
        let title = Self.displayName(url.deletingPathExtension().lastPathComponent, limit: 48)
        let name = filename
        log("selection: \(url.hasDirectoryPath ? "folder" : url.pathExtension.lowercased()); loading")

        let scoped = url.startAccessingSecurityScopedResource()
        let loader = self.load
        let loading = Task.detached(priority: .userInitiated) { () throws -> DialerThemeImport.Result in
            defer { if scoped { url.stopAccessingSecurityScopedResource() } }
            return try loader(url)
        }
        presentation = nil
        let operation = Task { [weak self] in
            defer { if self?.attempt == id { self?.work = nil } }
            do {
                let result = try await loading.value
                try Task.checkCancellation()
                guard let self, self.attempt == id, self.phase == .reading else { return }
                guard !result.isEmpty else { throw DesignError.dialerTheme }
                self.phase = .succeeded
                self.log("decoded \(result.light.count) light + \(result.dark.count) dark keys")
                self.output = Output(id: id, filename: name, title: title, light: result.light, dark: result.dark)
            } catch is CancellationError {
                self?.cancel(attempt: id)
            } catch {
                self?.fail(error, attempt: id)
            }
        }
        work = operation
        return operation
    }

    func cancel(attempt id: UUID) {
        guard id == attempt, isBusy || (phase == .cancelled && dismissedWithoutSelection) else { return }
        dismissedWithoutSelection = false
        work?.cancel()
        presentation = nil
        phase = .cancelled
        log("dialer import cancelled")
    }

    func pickerDismissed(attempt id: UUID) {
        guard id == attempt else { return }
        log("dialer picker dismissed phase=\(phase.rawValue)")
        guard phase == .choosing else { return }
        dismissedWithoutSelection = true
        presentation = nil
        phase = .cancelled
    }

    func acknowledge(_ id: UUID) -> Bool {
        guard id == attempt, phase == .succeeded, acknowledged != id else { return false }
        acknowledged = id
        log("editor accepted imported keys")
        return true
    }

    func clearFeedback() {
        guard !isBusy else { return }
        reset()
        phase = .idle
    }

    private func reset() {
        attempt = UUID()
        acknowledged = nil
        dismissedWithoutSelection = false
        output = nil
        filename = ""
        failureMessage = ""
    }

    private func fail(_ error: Error, attempt id: UUID) {
        guard id == attempt, phase == .choosing || isWorking else { return }
        let nsError = error as NSError
        log("failed phase=\(phase.rawValue) domain=\(nsError.domain) code=\(nsError.code)")
        failureMessage = String(error.localizedDescription.prefix(1024))
        presentation = nil
        phase = .failed
    }

    private static func displayName(_ text: String, limit: Int) -> String {
        String(String.UnicodeScalarView(text.unicodeScalars.filter {
            !CharacterSet.controlCharacters.contains($0)
        }).prefix(limit))
    }
}
