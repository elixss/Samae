// SPDX-License-Identifier: GPL-3.0-only

import SwiftUI
import UIKit

/// Links the Camera Control button to SpringBoard's flashlight for one boot.
/// Shares the single SpringBoard RemoteCall per boot with Animation Speed.
struct CameraFlashlightTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @EnvironmentObject private var app: AppModel
    @State private var multiplier = 1.0
    @State private var applying = false
    @State private var notice: String?
    @State private var requiresReboot = false
    @State private var linked = false

    private var supported: Bool { samae_camera_flashlight_supported() }

    var body: some View {
        List {
            Section {
                SamaeTabHero(
                    icon: "flashlight.on.fill", tint: .yellow,
                    title: L("Camera Control Flashlight"),
                    detail: L("Press Camera Control to switch the flashlight, locked or unlocked. No app opens."))
            }
            .samaeBannerRow()

            Section {
                Label(L("Settings → Camera → Camera Control: choose None"), systemImage: "1.circle.fill")
                Label(L("Set it to Single Click"), systemImage: "2.circle.fill")
                Label(L("Activate below after every restart"), systemImage: "3.circle.fill")
            } header: {
                Text(L("Setup"))
            } footer: {
                Text(L("With an app assigned, the button still opens that app and also switches the flashlight."))
            }
            .themedCard()

            if samae_animation_speed_supported() {
                Section {
                    HStack {
                        Text(L("Animation Speed"))
                        Spacer()
                        Text(String(format: "%.2f×", multiplier))
                            .monospacedDigit()
                            .foregroundStyle(.secondary)
                    }
                    Slider(value: $multiplier, in: 1.0...4.0, step: 0.25)
                        .disabled(applying || requiresReboot)
                } footer: {
                    Text(L("Both tools share one attempt per restart, so set the speed here if you want it too."))
                }
                .themedCard()
            }

            Section {
                Button(action: apply) {
                    Label(applying ? L("Applying…") :
                            (linked ? L("Active until restart") :
                                (requiresReboot ? L("Restart required") : L("Activate for this boot"))),
                          systemImage: linked ? "checkmark.circle.fill" : "bolt.fill")
                }
                .disabled(applying || requiresReboot || !supported)
            } footer: {
                if !supported {
                    Text(L("Available only on iPhone 17 Pro Max (24B156) and iPhone Duo (24B91034) with iOS 27.2.1."))
                } else {
                    Text(L("The link lives in memory only. Restart the iPhone to remove it."))
                }
            }
            .themedCard()
        }
        .navigationTitle(L("Camera Control Flashlight"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if applying {
                BusyOverlay(title: L("Linking Camera Control…"),
                            log: [L("Keep Samae open until the result appears. This can take several minutes.")])
            }
        }
        .onAppear { refresh() }
        .alert(Brand.name, isPresented: Binding(
            get: { notice != nil },
            set: { if !$0 { notice = nil } }
        )) {
            Button(L("OK")) { notice = nil }
        } message: {
            Text(notice ?? "")
        }
    }

    private func refresh() {
        requiresReboot = samae_animation_speed_requires_reboot()
        linked = samae_camera_flashlight_linked()
    }

    @MainActor private func apply() {
        refresh()
        guard supported, !applying, !requiresReboot else { return }
        let coefficient = 1.0 / multiplier
        let priorIdleTimerDisabled = UIApplication.shared.isIdleTimerDisabled
        UIApplication.shared.isIdleTimerDisabled = true
        applying = true
        SamaeLog.shared.append("[camera-flashlight] requested")
        Task.detached(priority: .userInitiated) {
            var failure: NSString?
            let success = samae_camera_flashlight_apply(coefficient, &failure)
            let failureText = failure as String?
            await MainActor.run {
                UIApplication.shared.isIdleTimerDisabled = priorIdleTimerDisabled
                applying = false
                refresh()
                let detail = failureText ?? L("The link was not confirmed.")
                notice = success
                    ? L("Linked. Press Camera Control to switch the flashlight. Activate it again after a restart.")
                    : detail
                SamaeLog.shared.append("[camera-flashlight] " + (success ? "observer registered" : "failed: " + detail))
                if success { Task { await app.rescan(showSpinner: false) } }
            }
        }
    }
}
