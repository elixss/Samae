// SPDX-License-Identifier: GPL-3.0-only

import SwiftUI
import UIKit

/// A read-only diagnostics hub. File access is requested only after the user
/// taps a scan button, so opening the page does not consume Terminus/ANE work.
struct DiagnosticsTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "stethoscope", tint: .teal,
                             title: L("Diagnostics"),
                             detail: L("Battery, thermal state, crashes and recordings"))
            }
            .samaeBannerRow()
            Section {
                NavigationLink { PowerTelemetryTool() } label: {
                    ToolRow(icon: "battery.100percent", tint: .green,
                            title: L("Battery & Thermals"),
                            detail: L("Live system state and optional Powerlog snapshot"))
                }
                NavigationLink { CrashDiagnosticsTool() } label: {
                    ToolRow(icon: "waveform.path.ecg.rectangle", tint: .orange,
                            title: L("Crash & Jetsam Reports"),
                            detail: L("Inspect local diagnostic reports"))
                }
                NavigationLink { VoiceMemosExportTool() } label: {
                    ToolRow(icon: "waveform", tint: .indigo,
                            title: L("Voice Memos Export"),
                            detail: L("Find and share local recordings"))
                }
            } footer: {
                Text(L("Protected scans can start Terminus. After a restart, apply Animation Speed first if you plan to use it."))
            }
            .themedCard()
        }
        .navigationTitle(L("Diagnostics"))
        .themedScreenBackground(themeID)
        .task {
            await Task.detached(priority: .utility) {
                DiagnosticsStore.cleanupStaleExports()
            }.value
        }
    }
}

private struct PowerTelemetryTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var samples: [PowerlogSample] = []
    @State private var thermalEvents: [PowerlogThermalEvent] = []
    @State private var busy = false
    @State private var errorText: String?
    @State private var priorBatteryMonitoring = false
    @State private var batteryLevel: Float = -1
    @State private var batteryState: UIDevice.BatteryState = .unknown
    @State private var thermalState: ProcessInfo.ThermalState?

    private var latest: PowerlogSample? { samples.first }

    var body: some View {
        List {
            Section(L("Current device state")) {
                LabeledContent(L("Battery"), value: batteryLevel >= 0
                               ? String(format: "%.0f%%", batteryLevel * 100) : L("Unavailable"))
                LabeledContent(L("Charging"), value: chargeDescription)
                LabeledContent(L("Thermal state"), value: thermalDescription)
                Button {
                    refreshSystemState()
                } label: { Label(L("Refresh current state"), systemImage: "arrow.clockwise") }
            }
            .themedCard()

            Section {
                Button {
                    loadPowerlog()
                } label: {
                    Label(busy ? L("Reading…") : L("Read Powerlog snapshot"),
                          systemImage: "externaldrive")
                }
                .disabled(busy)
                if let errorText {
                    Text(errorText).font(.footnote).foregroundStyle(.secondary)
                }
                if let sample = latest {
                    LabeledContent(L("Sample time"), value: sample.time.formatted(date: .abbreviated, time: .shortened))
                    metric(L("Reported max capacity"), sample.rawCapacity, "mAh")
                    metric(L("Nominal capacity"), sample.nominalCapacity, "mAh")
                    metric(L("Design capacity"), sample.designCapacity, "mAh")
                    metric(L("Cycle count"), sample.cycleCount, "")
                    metric(L("Voltage"), sample.voltage, "mV")
                    metric(L("Current"), sample.current, "mA")
                    if let temperature = sample.cellTemperature {
                        LabeledContent(L("Cell temperature"),
                                       value: String(format: "%.1f °C", temperature))
                    }
                }
            } header: {
                Text(L("Battery history"))
            } footer: {
                Text(L("Reading Powerlog can start Terminus. Apply Animation Speed first after a restart if you plan to use it. Powerlog values appear only when its database is readable."))
            }
            .themedCard()

            if samples.count > 1 {
                Section(L("Recent samples")) {
                    ForEach(samples.dropFirst().prefix(12)) { sample in
                        HStack {
                            Text(sample.time.formatted(date: .omitted, time: .shortened))
                            Spacer()
                            if let level = sample.level {
                                Text(String(format: "%.0f%%", level))
                            }
                            if let temperature = sample.cellTemperature {
                                Text(String(format: "%.1f °C", temperature))
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                .themedCard()
            }
            if !thermalEvents.isEmpty {
                Section {
                    ForEach(thermalEvents) { event in
                        LabeledContent(event.time.formatted(date: .abbreviated, time: .shortened),
                                       value: String(format: L("Level code %d"), event.levelCode))
                    }
                } header: {
                    Text(L("Recent thermal events"))
                } footer: {
                    Text(L("Thermal level codes are shown as recorded; their thresholds can differ between iOS builds."))
                }
                .themedCard()
            }
        }
        .navigationTitle(L("Battery & Thermals"))
        .themedScreenBackground(themeID)
        .onAppear {
            priorBatteryMonitoring = UIDevice.current.isBatteryMonitoringEnabled
            UIDevice.current.isBatteryMonitoringEnabled = true
            refreshSystemState()
        }
        .onDisappear { UIDevice.current.isBatteryMonitoringEnabled = priorBatteryMonitoring }
    }

    @ViewBuilder private func metric(_ title: String, _ value: Int?, _ unit: String) -> some View {
        if let value {
            LabeledContent(title, value: unit.isEmpty ? "\(value)" : "\(value) \(unit)")
        }
    }

    private var chargeDescription: String {
        switch batteryState {
        case .charging: return L("Charging")
        case .full: return L("Full")
        case .unplugged: return L("Unplugged")
        default: return L("Unknown")
        }
    }

    private var thermalDescription: String {
        switch thermalState {
        case .some(.nominal): return L("Nominal")
        case .some(.fair): return L("Fair")
        case .some(.serious): return L("Serious")
        case .some(.critical): return L("Critical")
        default: return L("Unknown")
        }
    }

    private func refreshSystemState() {
        batteryLevel = UIDevice.current.batteryLevel
        batteryState = UIDevice.current.batteryState
        thermalState = ProcessInfo.processInfo.thermalState
    }

    private func loadPowerlog() {
        guard !busy else { return }
        busy = true
        errorText = nil
        Task.detached(priority: .userInitiated) {
            let result = Result {
                (try DiagnosticsStore.powerlogSamples(),
                 (try? DiagnosticsStore.powerlogThermalEvents()) ?? [])
            }
            await MainActor.run {
                busy = false
                switch result {
                case .success(let value):
                    samples = value.0
                    thermalEvents = value.1
                    if value.0.isEmpty && value.1.isEmpty {
                        errorText = L("Powerlog is readable but has no compatible recent samples.")
                    }
                case .failure(let error):
                    errorText = error.localizedDescription
                }
            }
        }
    }
}

private struct CrashDiagnosticsTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var reports: [CrashReportSummary] = []
    @State private var search = ""
    @State private var busy = false
    @State private var errorText: String?

    private var filtered: [CrashReportSummary] {
        let query = search.trimmingCharacters(in: .whitespacesAndNewlines)
        return query.isEmpty ? reports : reports.filter {
            $0.process.localizedCaseInsensitiveContains(query) ||
                $0.name.localizedCaseInsensitiveContains(query) ||
                $0.kind.rawValue.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        List {
            Section {
                Button { scan() } label: {
                    Label(busy ? L("Scanning…") : L("Scan diagnostic reports"),
                          systemImage: "magnifyingglass")
                }
                .disabled(busy)
                if let errorText { Text(errorText).font(.footnote).foregroundStyle(.secondary) }
            } footer: {
                Text(L("This scan can start Terminus. Reports stay on the iPhone; nothing is deleted or uploaded."))
            }
            .themedCard()

            if !reports.isEmpty {
                Section(String(format: L("%d reports"), filtered.count)) {
                    ForEach(filtered) { report in
                        NavigationLink { CrashReportDetail(report: report) } label: {
                            VStack(alignment: .leading, spacing: 3) {
                                Text(report.process).font(.headline)
                                Text("\(report.kind.rawValue) · \(report.modified.formatted(date: .abbreviated, time: .shortened))")
                                    .font(.caption).foregroundStyle(.secondary)
                                Text(report.name).font(.caption2.monospaced())
                                    .lineLimit(1).foregroundStyle(.secondary)
                            }
                        }
                    }
                }
                .themedCard()
            }
        }
        .searchable(text: $search)
        .navigationTitle(L("Crash & Jetsam Reports"))
        .themedScreenBackground(themeID)
    }

    private func scan() {
        guard !busy else { return }
        busy = true
        errorText = nil
        Task.detached(priority: .userInitiated) {
            let result = Result { try DiagnosticsStore.crashReports() }
            await MainActor.run {
                busy = false
                switch result {
                case .success(let value):
                    reports = value
                    if value.isEmpty { errorText = L("No readable crash reports were found.") }
                case .failure(let error):
                    errorText = error.localizedDescription
                }
            }
        }
    }
}

private struct CrashReportDetail: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    let report: CrashReportSummary
    @State private var preview = ""
    @State private var errorText: String?
    @State private var export: DiagnosticsExport?
    @State private var lastExport: DiagnosticsExport?
    @State private var exportTask: Task<Void, Never>?
    @State private var exporting = false
    @State private var visible = false

    var body: some View {
        List {
            Section {
                LabeledContent(L("Process"), value: report.process)
                LabeledContent(L("Type"), value: report.kind.rawValue)
                LabeledContent(L("Date"), value: report.modified.formatted(date: .abbreviated, time: .shortened))
                LabeledContent(L("File size"), value: ByteCountFormatter.string(fromByteCount: report.size, countStyle: .file))
                Text(report.detail).font(.footnote).foregroundStyle(.secondary)
            }
            .themedCard()
            Section(L("Preview")) {
                if !preview.isEmpty {
                    Text(preview).font(.system(.caption2, design: .monospaced))
                        .textSelection(.enabled)
                } else if let errorText {
                    Text(errorText).foregroundStyle(.secondary)
                } else {
                    ProgressView()
                }
            }
            .themedCard()
        }
        .navigationTitle(report.name)
        .themedScreenBackground(themeID)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    share()
                } label: { Image(systemName: "square.and.arrow.up") }
                .disabled(exporting || export != nil)
            }
        }
        .sheet(item: $export, onDismiss: {
            lastExport?.cleanUp()
            lastExport = nil
        }) { DiagnosticsShareSheet(export: $0) }
        .onAppear { visible = true }
        .onDisappear {
            visible = false
            exportTask?.cancel()
            lastExport?.cleanUp()
            lastExport = nil
            export = nil
        }
        .task {
            let result = await Task.detached(priority: .userInitiated) {
                Result { try DiagnosticsStore.crashPreview(report) }
            }.value
            switch result {
            case .success(let value): preview = value
            case .failure(let error): errorText = error.localizedDescription
            }
        }
    }

    private func share() {
        guard !exporting, export == nil else { return }
        exporting = true
        exportTask = Task.detached(priority: .userInitiated) {
            let result = Result { try DiagnosticsStore.export(report.url, name: report.name) }
            let cancelled = Task<Never, Never>.isCancelled
            await MainActor.run {
                exporting = false
                exportTask = nil
                switch result {
                case .success(let value):
                    if cancelled || !visible { value.cleanUp() }
                    else { export = value; lastExport = value }
                case .failure(let error): errorText = error.localizedDescription
                }
            }
        }
    }
}

private struct VoiceMemosExportTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var recordings: [VoiceMemoSummary] = []
    @State private var busy = false
    @State private var errorText: String?
    @State private var export: DiagnosticsExport?
    @State private var lastExport: DiagnosticsExport?
    @State private var exportTask: Task<Void, Never>?
    @State private var exporting = false
    @State private var visible = false

    var body: some View {
        List {
            Section {
                Button { scan() } label: {
                    Label(busy ? L("Searching…") : L("Find local recordings"),
                          systemImage: "magnifyingglass")
                }
                .disabled(busy)
                if let errorText { Text(errorText).font(.footnote).foregroundStyle(.secondary) }
            } footer: {
                Text(L("This scan can start Terminus. Export copies one recording locally and opens the iOS share sheet."))
            }
            .themedCard()

            if !recordings.isEmpty {
                Section(String(format: L("%d recordings"), recordings.count)) {
                    ForEach(recordings) { recording in
                        HStack(spacing: 12) {
                            VStack(alignment: .leading, spacing: 3) {
                                Text(recording.title).font(.headline).lineLimit(2)
                                Text(recording.modified.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption).foregroundStyle(.secondary)
                                Text(ByteCountFormatter.string(fromByteCount: recording.size, countStyle: .file))
                                    .font(.caption2).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Button {
                                share(recording)
                            } label: { Image(systemName: "square.and.arrow.up") }
                                .buttonStyle(.borderless)
                                .disabled(exporting || export != nil)
                                .accessibilityLabel(L("Export recording"))
                        }
                    }
                }
                .themedCard()
            }
        }
        .navigationTitle(L("Voice Memos Export"))
        .themedScreenBackground(themeID)
        .sheet(item: $export, onDismiss: {
            lastExport?.cleanUp()
            lastExport = nil
        }) { DiagnosticsShareSheet(export: $0) }
        .onAppear { visible = true }
        .onDisappear {
            visible = false
            exportTask?.cancel()
            lastExport?.cleanUp()
            lastExport = nil
            export = nil
        }
    }

    private func scan() {
        guard !busy else { return }
        busy = true
        errorText = nil
        Task.detached(priority: .userInitiated) {
            let result = Result { try DiagnosticsStore.voiceMemos() }
            await MainActor.run {
                busy = false
                switch result {
                case .success(let value):
                    recordings = value
                    if value.isEmpty { errorText = L("No readable local recordings were found.") }
                case .failure(let error): errorText = error.localizedDescription
                }
            }
        }
    }

    private func share(_ recording: VoiceMemoSummary) {
        guard !exporting, export == nil else { return }
        exporting = true
        exportTask = Task.detached(priority: .userInitiated) {
            let name = recording.url.lastPathComponent
            let result = Result { try DiagnosticsStore.export(recording.url, name: name) }
            let cancelled = Task<Never, Never>.isCancelled
            await MainActor.run {
                exporting = false
                exportTask = nil
                switch result {
                case .success(let value):
                    if cancelled || !visible { value.cleanUp() }
                    else { export = value; lastExport = value }
                case .failure(let error): errorText = error.localizedDescription
                }
            }
        }
    }
}

private struct DiagnosticsShareSheet: UIViewControllerRepresentable {
    let export: DiagnosticsExport

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let view = UIActivityViewController(activityItems: [export.url], applicationActivities: nil)
        view.completionWithItemsHandler = { _, _, _, _ in export.cleanUp() }
        return view
    }

    func updateUIViewController(_ controller: UIActivityViewController, context: Context) {}
}
