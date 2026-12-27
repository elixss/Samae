// SPDX-License-Identifier: GPL-3.0-only

import SwiftUI
import UIKit

/// A bounded SpringBoard-only experiment for the exact 17 Pro Max build.
/// The native bridge refuses a second RemoteCall attempt in the same boot.
struct AnimationSpeedTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @EnvironmentObject private var app: AppModel
    @State private var multiplier = 1.5
    @State private var applying = false
    @State private var notice: String?
    @State private var requiresReboot = false

    private var supported: Bool { samae_animation_speed_supported() }

    private var coefficient: Double { 1.0 / multiplier }

    var body: some View {
        List {
            Section {
                SamaeTabHero(
                    icon: "speedometer", tint: .mint,
                    title: L("Animation Speed"),
                    detail: L("Shorten SpringBoard app opening and closing animations."))
            }
            .samaeBannerRow()

            if requiresReboot {
                Section {
                    Label(L("Animation attempt used this boot"),
                          systemImage: "lock.circle.fill")
                        .font(.headline)
                        .foregroundStyle(.orange)
                    Text(L("The control is locked until a full iPhone restart. The restart also restores stock speed."))
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                .themedCard()
            }

            Section {
                HStack {
                    Text(L("Speed"))
                    Spacer()
                    Text(String(format: "%.2f×", multiplier))
                        .monospacedDigit()
                        .foregroundStyle(.secondary)
                }
                Slider(value: $multiplier, in: 1.0...4.0, step: 0.25)
                    .disabled(applying || requiresReboot || !supported)
                Text(String(format: L("Animation duration: %.0f%% of stock"),
                            coefficient * 100))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            } header: {
                Text(L("SpringBoard"))
            } footer: {
                Text(L("This changes SpringBoard transitions for this boot. Animations inside other apps are separate."))
            }
            .themedCard()

            Section {
                Button {
                    apply()
                } label: {
                    Label(applying ? L("Applying…") :
                            (requiresReboot ? L("Restart required") : L("Apply for this boot")),
                          systemImage: "bolt.fill")
                }
                .disabled(applying || requiresReboot || !supported)
            } footer: {
                if !supported {
                    Text(L("Available only on iPhone 17 Pro Max with iOS 27.2.1 (24B156)."))
                } else if requiresReboot {
                    Text(L("Restart the iPhone before changing the speed again. A restart also restores stock speed."))
                } else {
                    Text(L("Use this before other Samae tools after restarting. One attempt per boot; restarting restores stock speed."))
                }
            }
            .themedCard()
        }
        .navigationTitle(L("Animation Speed"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if applying {
                BusyOverlay(title: L("Applying animation speed…"),
                            log: [L("Keep Samae open until the result appears. This can take several minutes.")])
            }
        }
        .onAppear { requiresReboot = samae_animation_speed_requires_reboot() }
        .alert(Brand.name, isPresented: Binding(
            get: { notice != nil },
            set: { if !$0 { notice = nil } }
        )) {
            Button(L("OK")) { notice = nil }
        } message: {
            Text(notice ?? "")
        }
    }

    @MainActor private func apply() {
        guard supported, !applying, !requiresReboot else { return }
        let value = coefficient
        let priorIdleTimerDisabled = UIApplication.shared.isIdleTimerDisabled
        UIApplication.shared.isIdleTimerDisabled = true
        applying = true
        SamaeLog.shared.append(String(format:
            "[animation] requested SpringBoard coefficient %.4f", value))
        Task.detached(priority: .userInitiated) {
            var failure: NSString?
            let success = samae_animation_speed_apply(value, &failure)
            let reboot = samae_animation_speed_requires_reboot()
            let failureText = failure as String?
            await MainActor.run {
                UIApplication.shared.isIdleTimerDisabled = priorIdleTimerDisabled
                let detail = failureText ?? L("The animation change was not verified.")
                applying = false
                requiresReboot = reboot
                notice = success
                    ? L("SpringBoard accepted and returned the new value. Check the visible animation speed; restarting restores stock speed.")
                    : detail
                SamaeLog.shared.append("[animation] " + (success ? "SpringBoard readback verified" : "failed: " + detail))
                if success { Task { await app.rescan(showSpinner: false) } }
            }
        }
    }
}
