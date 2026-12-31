// SPDX-License-Identifier: GPL-3.0-only
//
//  DeviceIdentity.swift
//  Samae
//
//  Stable hardware identity for logs and model-specific safety guards.

import Foundation
import Darwin

enum DeviceIdentity {
    /// `hw.machine`, e.g. `iPhone17,3` or `iPhone19,4`.
    static let modelIdentifier: String = {
        var size = 0
        guard sysctlbyname("hw.machine", nil, &size, nil, 0) == 0,
              size > 1 else { return "" }
        var buffer = [CChar](repeating: 0, count: size)
        guard sysctlbyname("hw.machine", &buffer, &size, nil, 0) == 0 else {
            return ""
        }
        return String(cString: buffer)
    }()

    /// Marketing names for the iPhone and iPad identifiers Samae can run on.
    /// Unknown identifiers fall back to just the hardware identifier.
    private static let marketingNames: [String: String] = [
        "iPhone12,1": "iPhone 11",
        "iPhone12,3": "iPhone 11 Pro",
        "iPhone12,5": "iPhone 11 Pro Max",
        "iPhone12,8": "iPhone SE (2020)",
        "iPhone13,1": "iPhone 12 mini",
        "iPhone13,2": "iPhone 12",
        "iPhone13,3": "iPhone 12 Pro",
        "iPhone13,4": "iPhone 12 Pro Max",
        "iPhone14,2": "iPhone 13 Pro",
        "iPhone14,3": "iPhone 13 Pro Max",
        "iPhone14,4": "iPhone 13 mini",
        "iPhone14,5": "iPhone 13",
        "iPhone14,6": "iPhone SE (3rd generation)",
        "iPhone14,7": "iPhone 14",
        "iPhone14,8": "iPhone 14 Plus",
        "iPhone15,2": "iPhone 14 Pro",
        "iPhone15,3": "iPhone 14 Pro Max",
        "iPhone15,4": "iPhone 15",
        "iPhone15,5": "iPhone 15 Plus",
        "iPhone16,1": "iPhone 15 Pro",
        "iPhone16,2": "iPhone 15 Pro Max",
        "iPhone17,1": "iPhone 16 Pro",
        "iPhone17,2": "iPhone 16 Pro Max",
        "iPhone17,3": "iPhone 16",
        "iPhone17,4": "iPhone 16 Plus",
        "iPhone17,5": "iPhone 16e",
        "iPhone18,1": "iPhone 17 Pro",
        "iPhone18,2": "iPhone 17 Pro Max",
        "iPhone18,3": "iPhone 17",
        "iPhone18,4": "iPhone Air",
        "iPhone18,5": "iPhone 17e",
        "iPhone19,2": "iPhone 18 Pro",
        "iPhone19,3": "iPhone 18 Pro Max (US)",
        "iPhone19,4": "iPhone Duo",
        "iPhone19,7": "iPhone 18 Pro Max",
        "iPad13,17": "iPad Air 5",
        "iPad16,1": "iPad mini (A17 Pro)",
    ]

    static var marketingName: String {
        marketingNames[modelIdentifier] ?? modelIdentifier
    }

    static var displayName: String {
        let name = marketingNames[modelIdentifier]
        guard let name, !modelIdentifier.isEmpty else {
            return modelIdentifier.isEmpty ? "iPhone" : modelIdentifier
        }
        return "\(name) (\(modelIdentifier))"
    }

    /// The foldable iPhone Duo. This model can boot-loop when the MobileGestalt
    /// iPadOS UI capabilities are enabled.
    static var isIPhoneDuo: Bool { modelIdentifier == "iPhone19,4" }
}
