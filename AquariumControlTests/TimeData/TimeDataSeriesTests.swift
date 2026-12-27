//
//  TimeDataSeriesTests.swift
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

/// Snapshot-tests TimeDataSeries SwiftUI telemetry chart views (overview, tank level, temperature, actuator, pH, conductivity, and humidity charts) in light and dark mode against reference PNG baselines.
// [utest->SW_REQ__ios__ui_timedata_charts]
final class TimeDataSeriesTests: XCTestCase {
    // Set this to true temporarily to renew references
    let recordMode = false
    
    @MainActor
    func testTimeDataSeriesMainTankLevelChartViewSnapshot() throws {
        assertThemeSnapshots(
            for: TimeDataSeriesMainTankLevelChart_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testTimeDataSeriesTemperatureChartViewSnapshot() throws {
        assertThemeSnapshots(
            for: TimeDataSeriesTemperatureChart_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testTimeDataSeriesActuatorChartViewSnapshot() throws {
        assertThemeSnapshots(
            for: TimeDataSeriesActuatorChart_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testTimeDataSeriespHChartViewSnapshot() throws {
        assertThemeSnapshots(
            for: TimeDataSeriespHChart_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testTimeDataSeriesConductivityChartViewSnapshot() throws {
        assertThemeSnapshots(
            for: TimeDataSeriesConductivityChart_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testTimeDataSeriesHumidityChartViewSnapshot() throws {
        assertThemeSnapshots(
            for: TimeDataSeriesHumidityChart_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testTimeDataSeriesViewSnapshot() throws {
        assertThemeSnapshots(
            for: TimeDataSeries_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
}

