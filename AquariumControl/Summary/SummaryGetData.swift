//
//  SummaryGetData.swift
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

/// A class that manages fetching and providing summary data for the aquarium.
@Observable
@MainActor
class SummaryGetData: SummaryDataProvider {
    /// The container for the summary data displayed in the table.
    var tableData: SummaryDataContainer
    
    /// The repository used to fetch summary data.
    private let repository: SummaryRepository
    
    /// Initializes a new instance of `SummaryGetData`.
    /// - Parameter repository: An optional `SummaryRepository` instance. If nil, the default instance from `DependencyInjection` is used.
    init(repository: SummaryRepository? = nil) {
        self.tableData = SummaryDataContainer()
        self.repository = repository ?? DependencyInjection.shared.summaryRepository
        
        Task {
            do {
                try await self.repository.summaryData.collect(
                    collector: FlowCollector<DataFetchResult<SummaryData>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    /// Fetches the latest summary data from the repository.
    func loadData() async {
        do {
            try await repository.fetchSummaryData()
        } catch {
            print("SummaryGetData: Error: \(error)")
        }
    }
    
    /// Handles the result of a data fetch operation.
    /// - Parameter result: The result of the data fetch, which can be loading, success, or error.
    private func handleResult(_ result: DataFetchResult<SummaryData>) {
        if (result as AnyObject) is DataFetchResultLoading {
            print("SummaryGetData: State is LOADING")
        } else if let success = result as? DataFetchResultSuccess<SummaryData> {
            print("SummaryGetData: State is SUCCESS")
            if let data = success.data {
                self.tableData = SummaryDataContainer(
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
            print("SummaryGetData: State is ERROR: \(error.errorMessage)")
        }
    }
}

#if DEBUG
/// A mock implementation of `SummaryDataProvider` for testing and previews.
@MainActor
@Observable
class SummaryMockData: SummaryDataProvider {
    /// The container for the mock summary data.
    var tableData: SummaryDataContainer
        
    /// Initializes a new instance of `SummaryMockData`.
    /// - Parameter data: The mock summary data container.
    init(data: SummaryDataContainer = SummaryDataContainer()) {
        self.tableData = data
    }
    
    /// A static property providing a default mock instance of `SummaryMockData`.
    static var mock: SummaryMockData {
        // Timezone-independent definition using the project's default UTC formatter
        let fixedDate = DateFormatter.defaultDisplayFormatter.date(from: "2025-12-31 13:00:00") ?? Date()
        
        return SummaryMockData(data: SummaryDataContainer(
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
    
    /// A mock implementation of `loadData` that does nothing.
    func loadData() async {}
}
#endif
