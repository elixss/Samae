// SPDX-License-Identifier: GPL-3.0-only
//
//  SamaeTerminusLifecycle.swift
//  Samae
//
//  Terminus changes the process socket queue and holds SpringBoard's RemoteCall
//  session. iOS must never suspend or terminate the app while that socket
//  carrier is still open: closing it from the kernel after the process dies
//  panics in sbflush (uipc_socket2.c). Terminus closes kernel access about ten
//  seconds after leaving the app and before a respring. Samae does the same,
//  and also releases synchronously on termination.

import Foundation
import UIKit

@MainActor
final class SamaeTerminusLifecycle {
    static let shared = SamaeTerminusLifecycle()

    private let backgroundGraceNanoseconds: UInt64 = 10_000_000_000
    private var generation = 0
    private var cleanupTask: Task<Void, Never>?
    private var backgroundTask: UIBackgroundTaskIdentifier = .invalid
    private var installed = false
    private var observers: [NSObjectProtocol] = []

    private init() {}

    /// Registers app lifecycle observers. Called from the app delegate once the
    /// UIApplication exists.
    func install() {
        guard !installed else { return }
        installed = true
        let center = NotificationCenter.default
        observers.append(center.addObserver(
            forName: UIApplication.didEnterBackgroundNotification,
            object: nil, queue: .main
        ) { [weak self] _ in
            Task { @MainActor in self?.didEnterBackground() }
        })
        observers.append(center.addObserver(
            forName: UIApplication.willEnterForegroundNotification,
            object: nil, queue: .main
        ) { [weak self] _ in
            Task { @MainActor in self?.willEnterForeground() }
        })
    }

    /// Called from UIApplicationDelegate.applicationWillTerminate before iOS
    /// tears the process down. This path must remain synchronous.
    func applicationWillTerminate() {
        generation += 1
        cleanupTask?.cancel()
        cleanupTask = nil
        SamaeTerminusLiveMode.shared.applicationWillTerminate()
        if SamaeTerminusKernelSessionActive() {
            SamaeTerminusReleaseKernelSession()
            SamaeLog.shared.append("[terminus] Kernel session released before app termination")
        }
        endBackgroundTask()
    }

    private func didEnterBackground() {
        guard SamaeTerminusKernelSessionActive() else { return }
        // Live Tweaks keeps the session open on purpose. Its silent-audio
        // assertion is armed at start; verify it before skipping the normal
        // ten-second release. If it cannot run, fall through to safe cleanup.
        if (SamaeTerminusLiveMode.shared.isActive ||
            SamaeTerminusLiveMode.shared.hasOperationKeepAlive),
           SamaeTerminusLiveMode.shared.ensureKeepAliveForBackground() {
            cleanupTask?.cancel()
            cleanupTask = nil
            endBackgroundTask()
            return
        }

        generation += 1
        let scheduledGeneration = generation
        cleanupTask?.cancel()
        endBackgroundTask()

        backgroundTask = UIApplication.shared.beginBackgroundTask(
            withName: "Close Terminus kernel"
        ) { [weak self] in
            // UIKit runs this while suspending the app. Restore the socket queue
            // immediately; waiting for a main-actor task here would be too late.
            let hadSession = SamaeTerminusKernelSessionActive()
            if hadSession {
                SamaeTerminusReleaseKernelSession()
                SamaeLog.shared.append("[terminus] Kernel session released at background expiry")
            }
            Task { @MainActor in self?.endBackgroundTask() }
        }

        cleanupTask = Task { [weak self] in
            guard let self else { return }
            try? await Task.sleep(nanoseconds: self.backgroundGraceNanoseconds)
            guard !Task.isCancelled, self.generation == scheduledGeneration else { return }
            await self.releaseAfterBackground()
        }
    }

    private func willEnterForeground() {
        generation += 1
        cleanupTask?.cancel()
        cleanupTask = nil
        endBackgroundTask()
        SamaeTerminusLiveMode.shared.syncWithNative()
    }

    private func releaseAfterBackground() async {
        guard !SamaeTerminusLiveMode.shared.isActive,
              !SamaeTerminusLiveMode.shared.hasOperationKeepAlive else { return }
        let didRelease = await Task.detached(priority: .userInitiated) { () -> Bool in
            guard SamaeTerminusKernelSessionActive() else { return false }
            SamaeTerminusReleaseKernelSession()
            return true
        }.value

        endBackgroundTask()
        cleanupTask = nil
        if didRelease {
            SamaeLog.shared.append("[terminus] Kernel session released after leaving the app")
        }
    }

    private func endBackgroundTask() {
        guard backgroundTask != .invalid else { return }
        UIApplication.shared.endBackgroundTask(backgroundTask)
        backgroundTask = .invalid
    }
}
