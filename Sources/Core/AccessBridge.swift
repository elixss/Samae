// SPDX-License-Identifier: GPL-3.0-only
//
//  AccessBridge.swift
//  Objective-C-callable grant over Samae's access stack, so the csstore reader
//  (CSStore) reaches files through the single access path: Terminus on
//  27.0–27.2.1 with automatic hotd0g fallback, otherwise Hotd0g's token fast
//  path/carrier/siriactionsd grant.
//

import Foundation

@objc(SamaeAccess)
final class SamaeAccess: NSObject {
    @objc static func grant(_ path: String) -> Bool {
        // Use an already-active Terminus session directly. In particular this
        // keeps PosterBoard's Spark/CSStore path from doing hotd0g carrier
        // discovery when the kernel route is already serving file access.
        #if !WIDGET_EXTENSION
        if SamaeTerminusAccess.isActive {
            return grantThroughSharedWrapper(path)
        }
        // Terminus first on supported builds; a successful automatic start is
        // still allowed to serve this grant without the hotd0g fallback.
        if SamaeTerminusAccess.shouldUseTerminus,
           SamaeTerminusAccess.ensureAccess() {
            return grantThroughSharedWrapper(path)
        }
        #endif
        // Only the failed/unsupported Terminus route prepares the hotd0g
        // carrier. The normal grant path handles the fallback itself.
        _ = Hotd0g.autoDiscoverCarrier()
        return grantThroughSharedWrapper(path)
    }

    @objc static func accessRouteDescription() -> String {
        Hotd0g.accessRouteDescription
    }

    private static func grantThroughSharedWrapper(_ path: String) -> Bool {
        do { try Hotd0g.grant(path); return true } catch { return false }
    }
}
