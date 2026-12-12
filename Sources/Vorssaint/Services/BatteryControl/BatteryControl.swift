// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

enum BatteryControlRequest: Codable, Sendable {
    case status
    case setLimit(Int?)
    case setHeatProtection(Bool)
    case startDischarge(target: Int)
    case stopDischarge
}

struct BatteryControlSnapshot: Codable, Sendable {
    var supportedLimits: [Int] = []
    var limit: Int?
    var failed = false
    var supportsHeatProtection = false
    var heatUsesBattery = false
    var heatEnabled = false
    var heatState: BatteryHeatState = .idle
    var supportsDischarge = false
    var dischargeActive = false
    var dischargeTarget: Int?
}

enum BatteryHeatState: String, Codable, Sendable {
    case idle, holding, reserve
}

enum BatteryControlPolicy {
    static let dischargeTimeout: TimeInterval = 2 * 60 * 60

    static func canDischarge(to target: Int, percent: Int?, physicallyPluggedIn: Bool,
                             heatState: BatteryHeatState, remaining: TimeInterval) -> Bool {
        guard (50..<100).contains(target), let percent, (target + 1...100).contains(percent) else {
            return false
        }
        return physicallyPluggedIn && heatState != .holding && remaining > 0
    }

    static func heatProtection(previous: BatteryHeatState, temperature: Double?, percent: Int,
                               connected: Bool) -> BatteryHeatState {
        guard connected, let temperature, (1...100).contains(temperature),
              temperature > 35 else { return .idle }
        if previous == .reserve { return .reserve }
        guard previous == .holding || temperature >= 38 else { return .idle }
        return percent <= 35 ? .reserve : .holding
    }

    static func shouldRestore(current: Int, original: Int, expected: Int, prior: Int?) -> Bool {
        current != original && (current == expected || current == prior)
    }

    static func holdCharge(at percent: Int, limit: Int, wasHolding: Bool) -> Bool {
        limit < 100 && (percent >= limit || (wasHolding && percent > limit - 2))
    }
}
