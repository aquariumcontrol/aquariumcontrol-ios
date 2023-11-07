//
//  TimeDataSeriesTests.swift
//  AquariumControlTests
//
//  Created by Uwe Martin on 07.11.23.
//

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

