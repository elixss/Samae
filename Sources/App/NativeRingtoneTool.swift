// SPDX-License-Identifier: GPL-3.0-only
//
// Offline conversion of user-selected media, with an opt-in native iOS 27
// ringtone registry path that is validated again before every write.

import SwiftUI
import UniformTypeIdentifiers

/// Monotonic token shared by this view's async work. `onDisappear` bumps the
/// generation; a staging/convert task that finishes afterwards sees the change,
/// cleans up its own private temp output, and skips touching view state.
private final class RingtoneLifecycle {
    private let lock = NSLock()
    private var generation = 0
    func current() -> Int { lock.lock(); defer { lock.unlock() }; return generation }
    func invalidate() { lock.lock(); generation += 1; lock.unlock() }
}

struct NativeRingtoneTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var source: NativeRingtoneSource?
    @State private var title = ""
    @State private var startSeconds = 0.0
    @State private var clipSeconds = 30.0
    @State private var library: NativeRingtoneLibrary?
    @State private var checking = false
    @State private var busy = false
    @State private var busyTitle = ""
    @State private var alertMessage: String?
    @State private var showImporter = false
    @State private var export: TemporaryExport?
    @State private var removeCandidate: NativeRingtoneItem?
    @State private var showRecoveryConfirmation = false
    @State private var lifecycle = RingtoneLifecycle()

    private var maxLength: Double {
        min(38, max(1, (source?.duration ?? 1) - startSeconds))
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "bell.and.waves.left.and.right.fill",
                             tint: .orange,
                             title: L("Native Ringtones"),
                             detail: L("Trim your own audio to a short iPhone ringtone."))
            }
            .samaeBannerRow()

            Section {
                Button { showImporter = true } label: {
                    Label(L("Choose an audio or video file"),
                          systemImage: "music.note.plus")
                }
                .disabled(busy)
                if let source {
                    LabeledContent(L("Selected file"), value: source.name)
                    LabeledContent(L("Source length"),
                                   value: String(format: "%.1f s", source.duration))
                    TextField(L("Ringtone name"), text: $title)
                        .textInputAutocapitalization(.words)
                    VStack(alignment: .leading, spacing: 5) {
                        HStack {
                            Text(L("Start"))
                            Spacer()
                            Text(String(format: "%.1f s", startSeconds))
                                .monospacedDigit().foregroundStyle(.secondary)
                        }
                        Slider(value: $startSeconds,
                               in: 0...max(0, source.duration - 1),
                               step: 0.5)
                            .onChange(of: startSeconds) { _, _ in
                                clipSeconds = min(clipSeconds, maxLength)
                            }
                    }
                    VStack(alignment: .leading, spacing: 5) {
                        HStack {
                            Text(L("Clip length"))
                            Spacer()
                            Text(String(format: "%.1f s", clipSeconds))
                                .monospacedDigit().foregroundStyle(.secondary)
                        }
                        Slider(value: $clipSeconds, in: 1...maxLength,
                               step: 0.5)
                    }
                }
            } header: {
                Text(L("Selected media"))
            } footer: {
                Text(L("Only the file you choose is copied and converted locally. The ringtone is at most 38 seconds."))
            }
            .themedCard()

            if source != nil {
                Section {
                    Button { convert(exportOnly: true) } label: {
                        Label(L("Convert and Export .m4r"),
                              systemImage: "square.and.arrow.up")
                    }
                    .disabled(busy || title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    Button { convert(exportOnly: false) } label: {
                        Label(L("Install in iPhone Ringtones"),
                              systemImage: "arrow.down.doc.fill")
                    }
                    .disabled(busy || library?.canInstall != true ||
                              title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                } footer: {
                    Text(L("Export works without system file access. Install edits the existing mobile-owned ringtone list; originals are backed up and checked. Open Settings → Sounds & Haptics → Ringtone to select a new tone."))
                }
                .themedCard()
            }

            Section {
                Button { inspectLibrary() } label: {
                    Label(checking ? L("Checking…") : L("Check iOS Ringtone Library"),
                          systemImage: "list.bullet")
                }
                .disabled(checking || busy)
                if let library {
                    Label(library.detail, systemImage:
                            library.canInstall ? "checkmark.shield" : "lock")
                        .font(.footnote)
                        .foregroundStyle(library.canInstall ? .green : .orange)
                }
                if NativeRingtoneStore.hasPendingChange {
                    Button(role: .destructive) {
                        showRecoveryConfirmation = true
                    } label: {
                        Label(L("Resolve interrupted ringtone change"),
                              systemImage: "arrow.uturn.backward")
                    }
                    .disabled(busy)
                }
            } header: {
                Text(L("System Library"))
            } footer: {
                Text(L("On the 17 Pro Max this check uses the mobile file route; it does not start the animation RemoteCall. If the schema or permissions differ, installation stays disabled."))
            }
            .themedCard()

            if let library, !library.items.isEmpty {
                Section(L("Registered Ringtones")) {
                    ForEach(library.items) { item in
                        HStack(spacing: 10) {
                            Image(systemName: "music.note")
                                .foregroundStyle(item.fileExists ? .orange : .secondary)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(item.displayName).font(.subheadline)
                                Text("\(item.fileName) · \(Double(item.durationMS) / 1000, specifier: "%.1f") s")
                                    .font(.caption.monospaced())
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            if item.ownedBySamae {
                                Button(role: .destructive) {
                                    removeCandidate = item
                                } label: {
                                    Image(systemName: "trash")
                                }
                                .buttonStyle(.borderless)
                                .accessibilityLabel(L("Remove imported ringtone"))
                            }
                        }
                    }
                }
                .themedCard()
            }
        }
        .navigationTitle(L("Native Ringtones"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if busy {
                BusyOverlay(title: busyTitle, log: [
                    L("Keep Samae open while the ringtone is converted or updated.")
                ])
            }
        }
        .fileImporter(isPresented: $showImporter,
                      allowedContentTypes: [.audio, .movie]) { result in
            if case .success(let url) = result { stage(url) }
            if case .failure(let error) = result {
                alertMessage = error.localizedDescription
            }
        }
        .sheet(item: $export, onDismiss: {
            export?.cleanUp()
            export = nil
        }) { value in
            ShareSheet(export: value)
        }
        .confirmationDialog(L("Remove this Samae ringtone?"),
                            isPresented: Binding(
                                get: { removeCandidate != nil },
                                set: { if !$0 { removeCandidate = nil } }),
                            titleVisibility: .visible) {
            if let item = removeCandidate {
                Button(L("Remove"), role: .destructive) {
                    removeCandidate = nil
                    remove(item)
                }
            }
            Button(L("Cancel"), role: .cancel) { removeCandidate = nil }
        } message: {
            Text(L("Only this ringtone's unchanged registry entry and matching audio file will be removed. Other ringtones stay in place."))
        }
        .confirmationDialog(L("Resolve the interrupted change?"),
                            isPresented: $showRecoveryConfirmation,
                            titleVisibility: .visible) {
            Button(L("Check and Recover")) { recover() }
            Button(L("Cancel"), role: .cancel) {}
        } message: {
            Text(L("Samae compares the current registry with both saved states. Unknown or partially changed data is left untouched for manual review."))
        }
        .alert(Brand.name, isPresented: Binding(
            get: { alertMessage != nil },
            set: { if !$0 { alertMessage = nil } }
        )) {
            Button(L("OK")) { alertMessage = nil }
        } message: {
            Text(alertMessage ?? "")
        }
        .onDisappear {
            lifecycle.invalidate()
            source?.cleanUp()
            source = nil
            export?.cleanUp()
            export = nil
        }
    }

    private func stage(_ url: URL) {
        guard !busy else { return }
        busy = true
        busyTitle = L("Preparing selected media…")
        let gen = lifecycle.current()
        Task {
            let result: Result<NativeRingtoneSource, Error>
            do {
                result = .success(try await NativeRingtoneStore.stage(url))
            } catch {
                result = .failure(error)
            }
            // The view went away (or was replaced) while staging: discard the
            // freshly copied private temp instead of leaking it, and leave view
            // state untouched.
            guard gen == lifecycle.current() else {
                if case .success(let prepared) = result { prepared.cleanUp() }
                return
            }
            source?.cleanUp()
            switch result {
            case .success(let prepared):
                source = prepared
                title = prepared.name
                startSeconds = 0
                clipSeconds = min(30, 38, prepared.duration)
            case .failure(let error):
                source = nil
                alertMessage = error.localizedDescription
            }
            busy = false
        }
    }

    private func inspectLibrary() {
        guard !checking else { return }
        checking = true
        Task.detached(priority: .userInitiated) {
            let result: Result<NativeRingtoneLibrary, Error>
            do { result = .success(try NativeRingtoneStore.inspect()) }
            catch { result = .failure(error) }
            await MainActor.run {
                checking = false
                switch result {
                case .success(let value): library = value
                case .failure(let error):
                    library = nil
                    alertMessage = error.localizedDescription
                }
            }
        }
    }

    private func convert(exportOnly: Bool) {
        guard let source, !busy else { return }
        let name = title
        let start = startSeconds
        let length = clipSeconds
        busy = true
        busyTitle = exportOnly
            ? L("Encoding ringtone…") : L("Installing ringtone…")
        let gen = lifecycle.current()
        Task {
            do {
                let encoded = try await NativeRingtoneStore.transcode(
                    source, start: start, length: length)
                defer { encoded.cleanUp() }
                // Dropped the view while encoding: the encoded temp is removed
                // by the defer above; do not create an export or touch state.
                guard gen == lifecycle.current() else { return }
                if exportOnly {
                    let data = try Data(contentsOf: encoded.url)
                    let name = title.trimmingCharacters(in: .whitespacesAndNewlines)
                        .replacingOccurrences(of: "/", with: "_")
                    export = try TemporaryExport(data: data,
                        name: (name.isEmpty ? "Ringtone" : name) + ".m4r")
                } else {
                    // The install itself is durable and journaled; let it run to
                    // completion even if the view is gone, then skip the UI
                    // update when its result would no longer be shown.
                    let item = try await Task.detached(priority: .userInitiated) {
                        try NativeRingtoneStore.install(encoded, title: name)
                    }.value
                    guard gen == lifecycle.current() else { return }
                    alertMessage = String(format: L("Installed “%@”. Choose it in Settings → Sounds & Haptics → Ringtone."), item.displayName)
                    inspectLibrary()
                }
            } catch {
                if gen == lifecycle.current() {
                    alertMessage = error.localizedDescription
                }
            }
            if gen == lifecycle.current() { busy = false }
        }
    }

    private func remove(_ item: NativeRingtoneItem) {
        guard !busy else { return }
        busy = true
        busyTitle = L("Removing imported ringtone…")
        Task.detached(priority: .userInitiated) {
            let result: Result<Void, Error>
            do {
                try NativeRingtoneStore.removeOwned(item)
                result = .success(())
            } catch { result = .failure(error) }
            await MainActor.run {
                busy = false
                switch result {
                case .success:
                    alertMessage = L("The imported ringtone was removed.")
                    inspectLibrary()
                case .failure(let error): alertMessage = error.localizedDescription
                }
            }
        }
    }

    private func recover() {
        guard !busy else { return }
        busy = true
        busyTitle = L("Checking ringtone recovery…")
        Task.detached(priority: .userInitiated) {
            let result: Result<String, Error>
            do { result = .success(try NativeRingtoneStore.recoverPending()) }
            catch { result = .failure(error) }
            await MainActor.run {
                busy = false
                switch result {
                case .success(let message):
                    alertMessage = message
                    inspectLibrary()
                case .failure(let error): alertMessage = error.localizedDescription
                }
            }
        }
    }
}
