// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeAppDecryptStore.swift
//  Samae
//
//  Model for the Terminus App Decrypt tool. App selection is userspace, the
//  decrypt engine is SamaeTerminusAppDecrypt (AGPL-3.0-only); this file only
//  drives it, tracks progress, and manages the finished-IPA library.

import SwiftUI
import UIKit

struct SamaeDecryptApp: Identifiable, Hashable {
    let bundleID: String
    let name: String
    let version: String
    let path: String
    var id: String { path }
}

struct SamaeDecryptIPA: Identifiable, Hashable {
    let url: URL
    let name: String
    let size: UInt64
    let modified: Date
    var id: String { url.path }
}

@MainActor
final class SamaeAppDecryptModel: ObservableObject {
    @Published var apps: [SamaeDecryptApp] = []
    @Published var ipas: [SamaeDecryptIPA] = []
    @Published var loadingApps = false
    @Published var busy = false
    @Published var available = false
    @Published var availabilityReason = ""
    @Published var phaseTitle = ""
    @Published var detail = ""
    @Published var fraction = 0.0
    @Published var resultURL: URL?
    @Published var warning: String?
    @Published var errorMessage: String?
    @Published var listError: String?

    func load() async {
        guard !loadingApps else { return }
        loadingApps = true
        var reason: NSString?
        available = SamaeTerminusAppDecryptAvailable(&reason)
        availabilityReason = (reason as String?) ?? ""
        let outcome = await Task.detached(priority: .userInitiated) {
            Self.loadApps()
        }.value
        apps = outcome.apps
        listError = outcome.error
        loadingApps = false
        await refreshIPAs()
    }

    func refreshIPAs() async {
        ipaRefreshGeneration += 1
        let generation = ipaRefreshGeneration
        let library = await Task.detached(priority: .userInitiated) {
            Self.scanIPAs()
        }.value
        guard generation == ipaRefreshGeneration else { return }
        ipas = library
    }

    private var ipaRefreshGeneration = 0

    func begin(_ app: SamaeDecryptApp) {
        guard !busy else { return }
        busy = true
        phaseTitle = L("Preparing")
        detail = app.name
        fraction = 0
        resultURL = nil
        warning = nil
        errorMessage = nil
    }

    func run(_ app: SamaeDecryptApp) async {
        guard busy else { return }
        if SamaeTerminusLiveMode.shared.isActive {
            busy = false
            phaseTitle = L("Couldn't Decrypt")
            errorMessage = L("Live Tweaks is active. Stop it before decrypting an app.")
            return
        }
        guard SamaeTerminusLiveMode.shared.beginOperationKeepAlive() else {
            busy = false
            phaseTitle = L("Couldn't Decrypt")
            errorMessage = L("The background keep-alive couldn't start, so the decrypt session wasn't opened.")
            return
        }
        UIApplication.shared.isIdleTimerDisabled = true
        defer {
            UIApplication.shared.isIdleTimerDisabled = false
            SamaeTerminusLiveMode.shared.endOperationKeepAlive()
        }

        let appInfo: [AnyHashable: Any] = [
            "bundleID": app.bundleID,
            "name": app.name,
            "version": app.version,
            "path": app.path,
        ]
        let result = await Task.detached(priority: .userInitiated) {
            () -> (String?, String?, String?) in
            var warning: NSString?
            var error: NSString?
            let ipa = SamaeTerminusDecryptApp(appInfo, { phase, detail, fraction in
                let index = Int(phase.rawValue)
                let text = detail
                Task { @MainActor [weak self] in
                    self?.applyProgress(phase: index, detail: text, fraction: fraction)
                }
            }, &warning, &error)
            return (ipa as String?, warning as String?, error as String?)
        }.value
        guard busy else { return }
        busy = false
        if let path = result.0 {
            let url = URL(fileURLWithPath: path)
            resultURL = url
            warning = result.1
            phaseTitle = L("IPA Ready")
            detail = url.lastPathComponent
            fraction = 1
        } else {
            errorMessage = result.2 ?? L("App Decrypt didn't return an IPA.")
            phaseTitle = L("Couldn't Decrypt")
        }
        await refreshIPAs()
    }

    func applyProgress(phase: Int, detail text: String, fraction value: Double) {
        guard busy else { return }
        switch phase {
        case 0: phaseTitle = L("Preparing session")
        case 1: phaseTitle = L("Starting the app")
        case 2: phaseTitle = L("Decrypting binaries")
        case 3: phaseTitle = L("Building the IPA")
        default: phaseTitle = L("Closing the session")
        }
        detail = text
        fraction = min(max(value, 0), 1)
    }

    func clearOperation() {
        guard !busy else { return }
        resultURL = nil
        warning = nil
        errorMessage = nil
        phaseTitle = ""
        detail = ""
        fraction = 0
    }

    func deleteIPA(_ ipa: SamaeDecryptIPA) async {
        let url = ipa.url
        await Task.detached(priority: .userInitiated) {
            try? FileManager.default.removeItem(at: url)
        }.value
        await refreshIPAs()
    }

    // MARK: - Filesystem helpers

    private nonisolated static func loadApps() -> (apps: [SamaeDecryptApp], error: String?) {
        guard SamaeTerminusAccess.ensureAccess() else {
            let reason = SamaeTerminusAccess.statusText
            return ([], reason.isEmpty ? "Terminus is not active." : reason)
        }
        var error: NSString?
        let raw = SamaeTerminusAppDecryptStoreApps(&error)
        var apps: [SamaeDecryptApp] = []
        for case let dict as [String: Any] in raw {
            guard let bundleID = dict["bundleID"] as? String, !bundleID.isEmpty,
                  let path = dict["path"] as? String, !path.isEmpty else { continue }
            let name = (dict["name"] as? String) ?? bundleID
            let version = (dict["version"] as? String) ?? ""
            apps.append(SamaeDecryptApp(bundleID: bundleID, name: name,
                                        version: version, path: path))
        }
        return (apps, error as String?)
    }

    private nonisolated static func scanIPAs() -> [SamaeDecryptIPA] {
        let fm = FileManager.default
        guard let docs = fm.urls(for: .documentDirectory, in: .userDomainMask).first else { return [] }
        let dir = docs.appendingPathComponent("Decrypted", isDirectory: true)
        Self.cleanupStaleArtifacts(in: dir)
        guard let items = try? fm.contentsOfDirectory(
            at: dir, includingPropertiesForKeys: [.fileSizeKey, .contentModificationDateKey, .isRegularFileKey],
            options: [.skipsHiddenFiles]) else { return [] }
        var out: [SamaeDecryptIPA] = []
        for url in items where url.pathExtension.lowercased() == "ipa" {
            guard let values = try? url.resourceValues(forKeys: [.fileSizeKey, .contentModificationDateKey, .isRegularFileKey]),
                  values.isRegularFile == true else { continue }
            out.append(SamaeDecryptIPA(
                url: url,
                name: url.lastPathComponent,
                size: UInt64(max(values.fileSize ?? 0, 0)),
                modified: values.contentModificationDate ?? .distantPast))
        }
        return out.sorted { $0.modified > $1.modified }
    }

    private nonisolated static func cleanupStaleArtifacts(in directory: URL) {
        let fm = FileManager.default
        let cutoff = Date().addingTimeInterval(-60 * 60)
        let keys: Set<URLResourceKey> = [.contentModificationDateKey]
        if let items = try? fm.contentsOfDirectory(at: directory,
                                                   includingPropertiesForKeys: Array(keys),
                                                   options: [.skipsHiddenFiles]) {
            for url in items where url.pathExtension.lowercased() == "part" {
                let date = (try? url.resourceValues(forKeys: keys))?.contentModificationDate ?? .distantPast
                if date < cutoff { try? fm.removeItem(at: url) }
            }
        }
        let temp = URL(fileURLWithPath: NSTemporaryDirectory(), isDirectory: true)
        if let items = try? fm.contentsOfDirectory(at: temp,
                                                   includingPropertiesForKeys: Array(keys),
                                                   options: []) {
            for url in items where url.lastPathComponent.hasPrefix("Decrypt-") {
                let date = (try? url.resourceValues(forKeys: keys))?.contentModificationDate ?? .distantPast
                if date < cutoff { try? fm.removeItem(at: url) }
            }
        }
    }
}
