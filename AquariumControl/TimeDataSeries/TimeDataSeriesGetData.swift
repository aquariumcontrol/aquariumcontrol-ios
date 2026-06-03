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
class TimeDataSeriesGetData: TimeDataSeriesDataProvider {
    var displayData: TimeDataSeries
    
    private let serverProfile: SharedAquariumControl.ControllerProfile?
    private let repository: TimeDataRepository
    
    init(serverProfile: SharedAquariumControl.ControllerProfile?, repository: TimeDataRepository? = nil) {
        self.serverProfile = serverProfile
        self.displayData = TimeDataSeries()
        self.repository = repository ?? DependencyInjection.shared.timeDataRepository
        
        Task {
            self.repository.timeDataSamples.collect(
                collector: FlowCollector<DataFetchResult<NSArray>> { [weak self] result in
                    self?.handleResult(result)
                },
                completionHandler: { _ in }
            )
        }
    }
    
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("TimeDataSeriesGetData: Error: \(error)")
        }
    }
    
    private func handleResult(_ result: DataFetchResult<NSArray>) {
        if let success = result as? DataFetchResultSuccess<NSArray> {
            if let samples = success.data as? [TimeDataSample] {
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
class TimeDataSeriesMockData: TimeDataSeriesDataProvider {
    var displayData: TimeDataSeries

    init(isEmpty: Bool = false) {
        if isEmpty {
            self.displayData = TimeDataSeries()
        } else {
                        var rawSamples: [TimeDataSeriesRawSample] = []
            
            var calendar = Calendar(identifier: .gregorian)
            calendar.timeZone = TimeZone(secondsFromGMT: 0)!
            let baseDate = calendar.date(from: DateComponents(year: 2024, month: 6, day: 1, hour: 12, minute: 0, second: 0))!
            
            for i in 0..<24 {
                let sampleDate = baseDate.addingTimeInterval(TimeInterval(i * 3600))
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

    func loadData() async {}
}
#endif
