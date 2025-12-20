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

@testable import AquariumControl

final class TimeDataSeriesTests: XCTestCase {
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    
    func testTimeDataSeriesMainTankLevelChartViewSnapshot() throws {
        TimeDataSeriesMainTankLevelChart_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testTimeDataSeriesTemperatureChartViewSnapshot() throws {
        TimeDataSeriesTemperatureChart_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testTimeDataSeriesActuatorChartViewSnapshot() throws {
        TimeDataSeriesActuatorChart_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testTimeDataSeriespHChartViewSnapshot() throws {
        TimeDataSeriespHChart_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testTimeDataSeriesConductivityChartViewSnapshot() throws {
        TimeDataSeriesConductivityChart_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testTimeDataSeriesHumidityChartViewSnapshot() throws {
        TimeDataSeriesHumidityChart_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testTimeDataSeriesViewSnapshot() throws {
        TimeDataSeries_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 2600)), named: platformName)
    }
}

