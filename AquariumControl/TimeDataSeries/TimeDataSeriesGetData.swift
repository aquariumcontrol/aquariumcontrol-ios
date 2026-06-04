//
//  TimeDataSeriesGetData.swift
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

@Observable
@MainActor
/// The `TimeDataSeriesGetData` class.
class TimeDataSeriesGetData: TimeDataSeriesDataProvider {
    /// The `displayData` property.
    var displayData: TimeDataSeries
    
    /// The `serverProfile` property.
    private let serverProfile: SharedAquariumControl.ControllerProfile?
    /// The `repository` property.
    private let repository: TimeDataRepository
    
    /// Initializes a new instance of the type.
    /// - Parameter serverProfile: The serverProfile parameter.
    /// - Parameter repository: The repository parameter.
    init(serverProfile: SharedAquariumControl.ControllerProfile?, repository: TimeDataRepository? = nil) {
        self.serverProfile = serverProfile
        self.displayData = TimeDataSeries()
        self.repository = repository ?? DependencyInjection.shared.timeDataRepository
        
        Task {
            do {
                try await self.repository.timeDataSamples.collect(
                    collector: FlowCollector<DataFetchResult<NSArray>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    /// The `loadData` function.
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("TimeDataSeriesGetData: Error: \(error)")
        }
    }
    
    /// The `handleResult` function.
    /// - Parameter result: The result parameter.
    private func handleResult(_ result: DataFetchResult<NSArray>) {
        if let success = result as? DataFetchResultSuccess<NSArray> {
            if let samples = success.data as? [TimeDataSample] {
                /// The `mappedSamples` property.
                let mappedSamples = samples.map { sample in
                    TimeDataSeriesRawSample(
                        timestamp: Date(timeIntervalSince1970: Double(sample.timestamp) / 1000.0),
                        temperature: sample.temperature,
                        temperatureFiltered: sample.temperatureFiltered,
                        pH: sample.pH,
                        pHFiltered: sample.pHFiltered,
                        conductivity: sample.conductivity,
                        conductivityFiltered: sample.conductivityFiltered,
                        refillInProgress: Int(sample.refillInProgress),
                        tankLevelSwitchPosition: Int(sample.mainTankLevelSwitchStatus),
                        surfaceVentilation: Int(sample.surfaceVentilation),
                        temperatureAmbient: sample.ambientTemperature,
                        humidityAmbient: sample.ambientHumidity,
                        heater: Int(sample.heater)
                    )
                }
                self.displayData = TimeDataSeries(rawSamples: mappedSamples)
            }
        }
    }
}

#if DEBUG
@MainActor
@Observable
/// The `TimeDataSeriesMockData` class.
class TimeDataSeriesMockData: TimeDataSeriesDataProvider {
    /// The `displayData` property.
    var displayData: TimeDataSeries

    /// Initializes a new instance of the type.
    /// - Parameter isEmpty: The isEmpty parameter.
    init(isEmpty: Bool = false) {
        if isEmpty {
            self.displayData = TimeDataSeries()
        } else {
            /// The `rawSamples` property.
            var rawSamples: [TimeDataSeriesRawSample] = []
            
            // Timezone-independent definition using the project's default UTC formatter
            /// The `baseDate` property.
            let baseDate = DateFormatter.defaultDisplayFormatter.date(from: "2024-06-01 14:00:00") ?? Date()
            
            for i in 0..<25 {
                /// The `sampleDate` property.
                let sampleDate = baseDate.addingTimeInterval(TimeInterval(i * 3600))
                /// The `sample` property.
                let sample = TimeDataSeriesRawSample(
                    timestamp: sampleDate,
                    temperature: 25.0 + sin(Double(i) * 0.5) * 0.5,
                    temperatureFiltered: 25.0,
                    pH: 8.1 + cos(Double(i) * 0.5) * 0.1,
                    pHFiltered: 8.1,
                    conductivity: 52000.0 + sin(Double(i) * 0.5) * 100,
                    conductivityFiltered: 52000.0,
                    refillInProgress: i % 12 == 0 ? 1 : 0,
                    tankLevelSwitchPosition: 1,
                    surfaceVentilation: i % 6 == 0 ? 1 : 0,
                    temperatureAmbient: 22.0 + sin(Double(i) * 0.3) * 2.0,
                    humidityAmbient: 55.0 + cos(Double(i) * 0.3) * 10.0,
                    heater: i % 4 == 0 ? 1 : 0
                )
                rawSamples.append(sample)
            }
            
            self.displayData = TimeDataSeries(rawSamples: rawSamples)
        }
    }

    /// The `loadData` function.
    func loadData() async {}
}
#endif
