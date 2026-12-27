// SPDX-License-Identifier: GPL-3.0-only
//
//  AccessBridge.swift
//  Objective-C-callable grant over Samae's access stack, so the csstore reader
//  (CSStore) reaches files through Hotd0g's path-aware access routing:
//  mobile-user helper on iPhone18,2/24B156, Terminus for other exact 24A/24B
//  paths, or the token fast path/carrier/siriactionsd grant elsewhere.
//

import Foundation

@objc(SamaeAccess)
final class SamaeAccess: NSObject {
    @objc static func grant(_ path: String) -> Bool {
        if !TerminusAccess.shouldUseTerminus ||
            Hotd0g.mobileHelperRoot(for: path) != nil {
            _ = Hotd0g.autoDiscoverCarrier()
        }
        do { try Hotd0g.grant(path); return true } catch { return false }
    }
}
