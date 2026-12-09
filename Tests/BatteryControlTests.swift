// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

enum BatteryControlTests {
    static func run(_ suite: TestSuite) {
        suite.expect(BatteryControlPolicy.holdCharge(at: 80, limit: 80, wasHolding: false), "hold at the limit")
        suite.expect(BatteryControlPolicy.holdCharge(at: 79, limit: 80, wasHolding: true), "hold in the buffer")
        suite.expect(!BatteryControlPolicy.holdCharge(at: 79, limit: 80, wasHolding: false), "do not enter hold in the buffer")
        suite.expect(!BatteryControlPolicy.holdCharge(at: 78, limit: 80, wasHolding: true), "resume below the buffer")
        suite.expect(BatteryControlPolicy.shouldRestore(current: 80, original: 100, expected: 90, prior: 80),
                     "restore a previous owned value after an interrupted write")
        suite.expect(!BatteryControlPolicy.shouldRestore(current: 85, original: 100, expected: 90, prior: 80),
                     "preserve a charge limit changed outside Vorssaint")
        suite.expect(!BatteryControlPolicy.shouldRestore(current: 100, original: 100, expected: 90, prior: nil),
                     "skip a write when the original setting is already in place")
        let thermal: (BatteryHeatState, Double?, Int, Bool) -> BatteryHeatState = BatteryControlPolicy.heatProtection
        suite.expect(thermal(.idle, 38, 85, true) == .holding, "enter thermal hold when hot on AC")
        suite.expect(thermal(.holding, 36, 85, true) == .holding, "maintain heat hysteresis")
        suite.expect(thermal(.holding, 35, 85, true) == .idle, "restore power after cooling")
        suite.expect(thermal(.holding, nil, 85, true) == .idle, "release when the sensor is lost")
        suite.expect(thermal(.holding, .nan, 85, true) == .idle, "reject corrupt temperature")
        suite.expect(thermal(.holding, 42, 35, true) == .reserve, "restore power at the battery floor")
        suite.expect(thermal(.reserve, 42, 38, true) == .reserve, "avoid cycling while hot after low-battery release")
        suite.expect(thermal(.holding, 42, 85, false) == .idle, "release on unplug")
        let request = BatteryControlRequest.setLimit(nil)
        let wire = try? JSONEncoder().encode(request)
        let decoded = wire.flatMap { try? JSONDecoder().decode(BatteryControlRequest.self, from: $0) }
        if case .setLimit(nil)? = decoded {
            suite.expect(true, "release survives XPC encoding")
        } else {
            suite.expect(false, "release survives XPC encoding")
        }
    }
}
