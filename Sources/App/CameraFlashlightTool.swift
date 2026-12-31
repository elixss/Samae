// SPDX-License-Identifier: GPL-3.0-only

import SwiftUI
import UIKit

/// Camera Control link through Samae's current Terminus SpringBoard session.
struct CameraFlashlightTool: View {
    @AppStorage(AppThemeStore.key) private var themeID = "default"
    @State private var applying = false
    @State private var linkedThisRun = false
    @State private var message: String?

    private var supported: Bool {
        SamaeTerminusCameraControlFlashlightSupported()
    }

    var body: some View {
        List {
            Section {
                SamaeTabHero(icon: "flashlight.on.fill", tint: .yellow,
                             title: L("Camera Control Flashlight"),
                             detail: L("Single press toggles the native flashlight."))
            }
            .samaeBannerRow()

            Section {
                Text(L("Restart before activating if CameraTorch or another Camera Control link has run this boot. iOS still handles a configured double click and opens its selected app."))
                    .font(.footnote)
                Button {
                    apply()
                } label: {
                    Label(applying ? L("Applying…") :
                            (linkedThisRun ? L("Active this run") : L("Activate for this boot")),
                          systemImage: linkedThisRun ? "checkmark.circle.fill" : "bolt.fill")
                }
                .disabled(applying || linkedThisRun || !supported)
            } footer: {
                Text(supported
                     ? L("The link is in memory. A respring or reboot removes it. Reopen Samae before another Terminus tweak.")
                     : L("Available only on iPhone 17 Pro Max (24B156) and iPhone Duo (24B91034)."))
            }
            .themedCard()
        }
        .navigationTitle(L("Camera Control Flashlight"))
        .navigationBarTitleDisplayMode(.inline)
        .themedScreenBackground(themeID)
        .overlay {
            if applying {
                BusyOverlay(title: L("Linking Camera Control…"),
                            log: [L("Keep Samae open until the result appears.")])
            }
        }
        .alert(Brand.name, isPresented: Binding(
            get: { message != nil }, set: { if !$0 { message = nil } }
        )) { Button(L("OK")) { message = nil } }
        message: { Text(message ?? "") }
    }

    @MainActor private func apply() {
        guard supported, !applying, !linkedThisRun else { return }
        let oldIdleTimer = UIApplication.shared.isIdleTimerDisabled
        UIApplication.shared.isIdleTimerDisabled = true
        applying = true
        Task.detached(priority: .userInitiated) {
            var failure: NSString?
            let success = SamaeTerminusApplyCameraControlFlashlight(&failure)
            let detail = failure as String?
            await MainActor.run {
                UIApplication.shared.isIdleTimerDisabled = oldIdleTimer
                applying = false
                linkedThisRun = success
                message = success
                    ? L("Camera Control is linked until SpringBoard restarts. Test single and double click.")
                    : (detail ?? L("Camera Control could not be linked."))
            }
        }
    }
}
