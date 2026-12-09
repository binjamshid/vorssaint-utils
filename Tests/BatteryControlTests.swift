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
        let discharge: (Int, Int?, Bool, BatteryHeatState, TimeInterval) -> Bool = BatteryControlPolicy.canDischarge
        suite.expect(discharge(80, 92, true, .idle, 400), "allow a bounded discharge on AC")
        suite.expect(!discharge(80, 80, true, .idle, 400), "stop at the configured target")
        suite.expect(!discharge(80, nil, true, .idle, 400), "restore power if capacity goes missing")
        suite.expect(!discharge(80, 92, false, .idle, 400), "restore power when AC is removed")
        suite.expect(!discharge(80, 92, true, .holding, 400), "give the heat policy precedence")
        suite.expect(!discharge(80, 92, true, .idle, 0), "restore power at the deadline")
        suite.expect(!discharge(49, 92, true, .idle, 400), "reject a discharge below the reserve")
        suite.expect(!discharge(80, 101, true, .idle, 400), "reject invalid capacity")
        suite.expect(!BatteryControlPolicy.holdCharge(at: 100, limit: 100, wasHolding: false), "100% allows ordinary charging")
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
