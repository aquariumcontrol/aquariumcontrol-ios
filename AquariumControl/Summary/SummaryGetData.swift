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

@Observable
@MainActor
class SummaryGetData: SummaryDataProvider {
    var tableData: SummaryDataContainer
    
    private let repository: SummaryRepository
    
    init(repository: SummaryRepository? = nil) {
        self.tableData = SummaryDataContainer()
        self.repository = repository ?? DependencyInjection.shared.summaryRepository
        
        Task {
            self.repository.summaryData.collect(
                collector: FlowCollector<DataFetchResult<SummaryData>> { [weak self] result in
                    self?.handleResult(result)
                },
                completionHandler: { _ in }
            )
        }
    }
    
    func loadData() async {
        do {
            try await repository.fetchSummaryData()
        } catch {
            print("SummaryGetData: Error: \(error)")
        }
    }
    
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
@MainActor
@Observable
class SummaryMockData: SummaryDataProvider {
    var tableData: SummaryDataContainer
        
    init(data: SummaryDataContainer = SummaryDataContainer()) {
        self.tableData = data
    }
    
    static var mock: SummaryMockData {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        
        var components = DateComponents()
        components.year = 2025
        components.month = 12
        components.day = 31
        components.hour = 13
        components.minute = 0
        components.second = 0
        
        let fixedDate = calendar.date(from: components) ?? Date()
        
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
    
    func loadData() async {}
}
#endif
