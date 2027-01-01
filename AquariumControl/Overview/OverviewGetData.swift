//
//  OverviewGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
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

import Foundation
import SharedAquariumControl
import Observation

/// A class that manages fetching and providing overview data for the aquarium.
@Observable
@MainActor
class OverviewGetData: OverviewDataProvider {
    /// The container for the overview data displayed in the table.
    var tableData: OverviewDataContainer
    
    /// The repository used to fetch overview data.
    private let repository: OverviewRepository
    
    /// Initializes a new instance of `OverviewGetData`.
    /// - Parameter repository: An optional `OverviewRepository` instance. If nil, the default instance from `DependencyInjection` is used.
    init(repository: OverviewRepository? = nil) {
        self.tableData = OverviewDataContainer()
        self.repository = repository ?? DependencyInjection.shared.overviewRepository
        
        Task {
            do {
                try await self.repository.overviewData.collect(
                    collector: FlowCollector<DataFetchResult<OverviewData>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    /// Fetches the latest overview data from the repository.
    func loadData() async {
        do {
            try await repository.fetchOverviewData()
        } catch {
            print("OverviewGetData: Error: \(error)")
        }
    }
    
    /// Handles the result of a data fetch operation.
    /// - Parameter result: The result of the data fetch, which can be loading, success, or error.
    private func handleResult(_ result: DataFetchResult<OverviewData>) {
        if (result as AnyObject) is DataFetchResultLoading {
            print("OverviewGetData: State is LOADING")
        } else if let success = result as? DataFetchResultSuccess<OverviewData> {
            print("OverviewGetData: State is SUCCESS")
            if let data = success.data {
                self.tableData = OverviewDataContainer(
                    timestamp: Date(timeIntervalSince1970: Double(data.timestamp) / 1000.0),
                    tempWater: data.waterTemperature,
                    tempWaterFiltered: data.filteredWaterTemperature,
                    pH: data.phValue,
                    pHFiltered: data.filteredPhValue,
                    conductivity: data.conductivity,
                    conductivityFiltered: data.filteredConductivity,
                    tankLevelSwitch: data.tankLevelSwitchPosition,
                    surfaceVentilation: data.surfaceVentilationStatus == "ON",
                    tempAmbient: data.ambientTemperature,
                    humidityAmbient: data.ambientHumidity,
                    heating: data.heatingStatus == "ON"
                )
            }
        } else if let error = (result as AnyObject) as? DataFetchResultError {
            print("OverviewGetData: State is ERROR: \(error.errorMessage)")
        }
    }
}

#if DEBUG
/// A mock implementation of `OverviewDataProvider` for testing and previews.
@MainActor
@Observable
class OverviewMockData: OverviewDataProvider {
    /// The container for the mock overview data.
    var tableData: OverviewDataContainer
        
    /// Initializes a new instance of `OverviewMockData`.
    /// - Parameter data: The mock overview data container.
    init(data: OverviewDataContainer = OverviewDataContainer()) {
        self.tableData = data
    }
    
    /// A static property providing a default mock instance of `OverviewMockData`
    /// with water level HIGH (green border), heating ON (red border), and ventilation ON (blue border).
    static var mock: OverviewMockData {
        // Timezone-independent definition using the project's default UTC formatter
        let fixedDate = DateFormatter.defaultDisplayFormatter.date(from: "2025-12-31 13:00:00") ?? Date()
        
        return OverviewMockData(data: OverviewDataContainer(
            timestamp: fixedDate,
            tempWater: 25.0,
            tempWaterFiltered: 25.1,
            pH: 7.0,
            pHFiltered: 7.1,
            conductivity: 50000,
            conductivityFiltered: 50001,
            tankLevelSwitch: "HIGH",
            surfaceVentilation: true,
            tempAmbient: 23.0,
            humidityAmbient: 70.0,
            heating: true
        ))
    }

    /// A mock instance with water level LOW (yellow border) and heating/ventilation OFF.
    static var mockLowLevelOff: OverviewMockData {
        let fixedDate = DateFormatter.defaultDisplayFormatter.date(from: "2025-12-31 13:00:00") ?? Date()

        return OverviewMockData(data: OverviewDataContainer(
            timestamp: fixedDate,
            tempWater: 25.2,
            tempWaterFiltered: 25.2,
            pH: 8.15,
            pHFiltered: 8.15,
            conductivity: 52300,
            conductivityFiltered: 52300,
            tankLevelSwitch: "LOW",
            surfaceVentilation: false,
            tempAmbient: 23.0,
            humidityAmbient: 60.0,
            heating: false
        ))
    }
    
    /// A mock implementation of `loadData` that does nothing.
    func loadData() async {}
}
#endif
