// SPDX-License-Identifier: GPL-3.0-only

import SwiftUI
import UIKit

struct AppDataBackupView: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var apps: [AppDataTarget] = []
    @State private var search = ""
    @State private var scanning = false
    @State private var hasScanned = false
    @State private var confirmScan = false
    @State private var recovering = false
    @State private var message: String?
    @State private var confirmRecovery = false
    @State private var confirmArchive = false

    private var visible: [AppDataTarget] {
        let term = search.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !term.isEmpty else { return apps }
        return apps.filter { $0.name.localizedCaseInsensitiveContains(term) ||
            $0.bundleID.localizedCaseInsensitiveContains(term) }
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "externaldrive.badge.timemachine", tint: .indigo,
                             title: L("App Data Backups"),
                             detail: L("Save an app's Documents and preferences, then export or restore them."))
            }
            .samaeBannerRow()

            if AppDataBackupStore.hasPendingRestore {
                Section {
                    Button(role: .destructive) { confirmRecovery = true } label: {
                        Label(L("Recover interrupted restore"), systemImage: "exclamationmark.arrow.triangle.2.circlepath")
                    }
                    Button { confirmArchive = true } label: {
                        Label(L("Archive unresolved restore record"), systemImage: "archivebox")
                    }
                    .disabled(recovering)
                } footer: {
                    Text(L("An earlier restore stopped before its safety copy was fully put back. Keep the affected app closed until recovery finishes."))
                }
                .themedCard()
            }

            if scanning {
                Section { ProgressView(L("Finding installed apps…")) }
                    .themedCard()
            } else if apps.isEmpty {
                ContentUnavailableView(hasScanned ? L("No apps found") : L("Scan to find apps"),
                                       systemImage: "square.stack.3d.up.slash",
                                       description: Text(hasScanned
                                           ? L("Use Test Access in Settings, then scan again.")
                                           : L("App discovery starts when you tap Scan.")))
                    .listRowBackground(Color.clear)
            } else {
                Section(L("Installed Apps")) {
                    ForEach(visible) { app in
                        NavigationLink { AppDataBackupDetailView(target: app) } label: {
                            SamaeAppRow(name: app.name, bundleID: app.bundleID)
                        }
                    }
                }
                .themedCard()
            }
        }
        .navigationTitle(L("App Data Backups"))
        .samaeSearch(text: $search, prompt: "Search apps or Bundle ID")
        .themedScreenBackground(themeID)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(L("Scan"), systemImage: "arrow.clockwise", action: startScan)
                    .disabled(scanning || recovering)
            }
        }
        .task { if apps.isEmpty && !Hotd0g.usesMobileHelperOn17PM { scan() } }
        .confirmationDialog(L("Scan installed apps now?"),
                            isPresented: $confirmScan, titleVisibility: .visible) {
            Button(L("Scan apps")) { scan() }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("On this iPhone, app discovery may start Terminus. If you plan to change Animation Speed, do that first after restarting."))
        }
        .confirmationDialog(L("Recover the interrupted restore?"),
                            isPresented: $confirmRecovery, titleVisibility: .visible) {
            Button(L("Recover Safety Backup"), role: .destructive) { recover() }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("Close the affected app first. Automatic recovery only changes files that still match a verified snapshot; changed or partial files require manual review of the safety backup."))
        }
        .confirmationDialog(L("Archive the unresolved restore record?"),
                            isPresented: $confirmArchive, titleVisibility: .visible) {
            Button(L("Archive Record")) { archive() }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("No app data will be changed. The safety backup stays in Samae, but automatic recovery will no longer be offered."))
        }
        .alert(Brand.name, isPresented: Binding(
            get: { message != nil }, set: { if !$0 { message = nil } }
        )) { Button(L("OK")) { message = nil } } message: { Text(message ?? "") }
    }

    private func startScan() {
        if Hotd0g.usesMobileHelperOn17PM && !TerminusAccess.isActive &&
            !samae_animation_speed_requires_reboot() {
            confirmScan = true
        } else {
            scan()
        }
    }

    private func scan() {
        guard !scanning else { return }
        scanning = true
        Task.detached(priority: .userInitiated) {
            let result = AppDataBackupStore.targets()
            await MainActor.run {
                apps = result
                scanning = false
                hasScanned = true
            }
        }
    }

    private func recover() {
        guard !recovering else { return }
        recovering = true
        Task.detached(priority: .userInitiated) {
            let result: Result<String, Error>
            do { result = .success(try AppDataBackupStore.recoverPending()) }
            catch { result = .failure(error) }
            await MainActor.run {
                recovering = false
                switch result {
                case .success(let text): message = text
                case .failure(let error): message = error.localizedDescription
                }
            }
        }
    }

    private func archive() {
        guard !recovering else { return }
        recovering = true
        Task.detached(priority: .userInitiated) {
            let result: Result<String, Error>
            do { result = .success(try AppDataBackupStore.archivePending()) }
            catch { result = .failure(error) }
            await MainActor.run {
                recovering = false
                switch result {
                case .success(let text): message = text
                case .failure(let error): message = error.localizedDescription
                }
            }
        }
    }
}

private struct AppDataBackupDetailView: View {
    let target: AppDataTarget
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var snapshots: [AppDataSnapshot] = []
    @State private var busy = false
    @State private var busyTitle = ""
    @State private var message: String?
    @State private var confirmRestore: AppDataSnapshot?
    @State private var confirmDelete: AppDataSnapshot?
    @State private var exportURL: URL?

    var body: some View {
        List {
            Section {
                SamaeAppRow(name: target.name, bundleID: target.bundleID)
                Button {
                    makeBackup()
                } label: {
                    Label(L("Back Up Documents and Preferences"), systemImage: "externaldrive.badge.plus")
                }
                .disabled(busy || AppDataBackupStore.hasPendingRestore)
            } footer: {
                Text(L("Close the app before backing up or restoring. This tool saves Documents and Library/Preferences; it does not include app groups or caches. Restore only replaces files still present in the app, preserving their metadata."))
            }
            .themedCard()

            if snapshots.isEmpty {
                ContentUnavailableView(L("No app data backups yet"), systemImage: "externaldrive",
                                       description: Text(L("Back up this app to keep a local copy. You can export it as a ZIP.")))
                    .listRowBackground(Color.clear)
            } else {
                Section(L("Local Backups")) {
                    ForEach(snapshots) { snapshot in
                        VStack(alignment: .leading, spacing: 9) {
                            Text(snapshot.createdAt.formatted(date: .abbreviated, time: .shortened))
                                .font(.headline)
                            Text(String(format: L("%d files · %@"), snapshot.fileCount,
                                        ByteCountFormatter.string(fromByteCount: snapshot.bytes, countStyle: .file)))
                                .font(.caption).foregroundStyle(.secondary)
                            if snapshot.skippedLinks > 0 {
                                Text(String(format: L("%d links or special files were skipped"), snapshot.skippedLinks))
                                    .font(.caption).foregroundStyle(.orange)
                            }
                            HStack {
                                Button(L("Export ZIP"), systemImage: "square.and.arrow.up") { export(snapshot) }
                                Spacer()
                                Button(L("Restore"), systemImage: "arrow.uturn.backward") { confirmRestore = snapshot }
                                    .disabled(snapshot.fileCount == 0)
                                Button(role: .destructive) { confirmDelete = snapshot } label: {
                                    Image(systemName: "trash")
                                }
                                .accessibilityLabel(L("Delete Backup"))
                            }
                            .buttonStyle(.borderless)
                            .disabled(busy || AppDataBackupStore.hasPendingRestore)
                        }
                        .padding(.vertical, 5)
                    }
                }
                .themedCard()
            }
        }
        .navigationTitle(target.name)
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if busy { BusyOverlay(title: busyTitle, log: []) }
        }
        .task { refresh() }
        .sheet(isPresented: Binding(
            get: { exportURL != nil },
            set: { if !$0 { cleanupExport() } }
        )) {
            if let exportURL { AppDataBackupShareSheet(url: exportURL) }
        }
        .confirmationDialog(L("Restore this app's data?"),
                            isPresented: Binding(
                                get: { confirmRestore != nil },
                                set: { if !$0 { confirmRestore = nil } }
                            ), titleVisibility: .visible) {
            Button(L("Restore Backed-Up Files"), role: .destructive) {
                if let chosen = confirmRestore { restore(chosen) }
                confirmRestore = nil
            }
            Button(L("Cancel"), role: .cancel) { confirmRestore = nil }
        } message: {
            Text(L("Close the app first. Only existing files in this backup are replaced; unrelated files stay. Samae saves the current data as another backup before writing."))
        }
        .confirmationDialog(L("Delete this local backup?"),
                            isPresented: Binding(
                                get: { confirmDelete != nil },
                                set: { if !$0 { confirmDelete = nil } }
                            ), titleVisibility: .visible) {
            Button(L("Delete Backup"), role: .destructive) {
                if let chosen = confirmDelete { delete(chosen) }
                confirmDelete = nil
            }
            Button(L("Cancel"), role: .cancel) { confirmDelete = nil }
        }
        .alert(Brand.name, isPresented: Binding(
            get: { message != nil }, set: { if !$0 { message = nil } }
        )) { Button(L("OK")) { message = nil } } message: { Text(message ?? "") }
    }

    private func refresh() { snapshots = AppDataBackupStore.snapshots(for: target) }

    private func makeBackup() {
        busy = true
        busyTitle = L("Backing up app data…")
        Task.detached(priority: .userInitiated) {
            let result: Result<AppDataSnapshot, Error>
            do { result = .success(try AppDataBackupStore.makeBackup(for: target)) }
            catch { result = .failure(error) }
            await MainActor.run {
                busy = false
                refresh()
                switch result {
                case .success(let snapshot):
                    message = String(format: L("Saved %d files. Export the ZIP to keep a copy outside Samae."),
                                     snapshot.fileCount)
                case .failure(let error): message = error.localizedDescription
                }
            }
        }
    }

    private func restore(_ snapshot: AppDataSnapshot) {
        busy = true
        busyTitle = L("Restoring app data…")
        Task.detached(priority: .userInitiated) {
            let result: Result<AppDataSnapshot, Error>
            do { result = .success(try AppDataBackupStore.restore(snapshot, for: target)) }
            catch { result = .failure(error) }
            await MainActor.run {
                busy = false
                refresh()
                switch result {
                case .success:
                    message = L("The backed-up files were restored and the previous data was saved as a safety backup.")
                case .failure(let error): message = error.localizedDescription
                }
            }
        }
    }

    private func export(_ snapshot: AppDataSnapshot) {
        busy = true
        busyTitle = L("Preparing ZIP export…")
        Task.detached(priority: .userInitiated) {
            let result: Result<URL, Error>
            do { result = .success(try AppDataBackupStore.export(snapshot)) }
            catch { result = .failure(error) }
            await MainActor.run {
                busy = false
                switch result {
                case .success(let url): exportURL = url
                case .failure(let error): message = error.localizedDescription
                }
            }
        }
    }

    private func delete(_ snapshot: AppDataSnapshot) {
        busy = true
        busyTitle = L("Deleting local backup…")
        Task.detached(priority: .userInitiated) {
            let result: Result<Void, Error>
            do { try AppDataBackupStore.delete(snapshot); result = .success(()) }
            catch { result = .failure(error) }
            await MainActor.run {
                busy = false
                refresh()
                if case .failure(let error) = result { message = error.localizedDescription }
            }
        }
    }

    private func cleanupExport() {
        if let exportURL {
            let directory = exportURL.deletingLastPathComponent()
            let root = FileManager.default.temporaryDirectory.appendingPathComponent("SamaeAppDataExports")
            if directory.deletingLastPathComponent().standardizedFileURL == root.standardizedFileURL {
                try? FileManager.default.removeItem(at: directory)
            }
        }
        exportURL = nil
    }
}

private struct AppDataBackupShareSheet: UIViewControllerRepresentable {
    let url: URL
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: [url], applicationActivities: nil)
    }
    func updateUIViewController(_ controller: UIActivityViewController, context: Context) {}
}
