//
//  OverviewTests.swift
//  AquariumControlTests
//
//  Created by Uwe Martin on 07.11.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import PreviewSnapshotsTesting
import SnapshotTesting
import SwiftUI
import XCTest
import SharedAquariumControl
import PreviewSnapshots

@testable import AquariumControl

/// Snapshot-tests the OverviewView live telemetry overview dashboard and each individual OverviewTile variation in light and dark mode against reference PNG baselines.
// [utest->SW_REQ__ios__ui_overview_dashboard]
final class OverviewTests: XCTestCase {
    // Set this to true temporarily to renew references
    let recordMode = false

    private let tileLayout: SwiftUISnapshotLayout = .fixed(width: 160, height: 140)
    
    @MainActor
    func testOverviewViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.OverviewMockData> = Overview_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }

    @MainActor
    func testWaterTemperatureTileSnapshot() throws {
        assertThemeSnapshots(
            for: OverviewTile_Previews.waterTemperatureSnapshots,
            platformName: "iOS",
            layout: tileLayout,
            record: recordMode
        )
    }

    @MainActor
    func testPhTileSnapshot() throws {
        assertThemeSnapshots(
            for: OverviewTile_Previews.phSnapshots,
            platformName: "iOS",
            layout: tileLayout,
            record: recordMode
        )
    }

    @MainActor
    func testConductivityTileSnapshot() throws {
        assertThemeSnapshots(
            for: OverviewTile_Previews.conductivitySnapshots,
            platformName: "iOS",
            layout: tileLayout,
            record: recordMode
        )
    }

    @MainActor
    func testWaterLevelTileSnapshot() throws {
        assertThemeSnapshots(
            for: OverviewTile_Previews.waterLevelSnapshots,
            platformName: "iOS",
            layout: tileLayout,
            record: recordMode
        )
    }

    @MainActor
    func testHeatingTileSnapshot() throws {
        assertThemeSnapshots(
            for: OverviewTile_Previews.heatingSnapshots,
            platformName: "iOS",
            layout: tileLayout,
            record: recordMode
        )
    }

    @MainActor
    func testVentilationTileSnapshot() throws {
        assertThemeSnapshots(
            for: OverviewTile_Previews.ventilationSnapshots,
            platformName: "iOS",
            layout: tileLayout,
            record: recordMode
        )
    }
}
