//
//  HeatingGetDailyStatsData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.01.2025.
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
class HeatingGetDailyStatsData: HeatingDailyStatsDataProvider {
    var heatingStatsData: HeatingStatsData
    
    private let repository: HeatingStatsRepository
    
    init(repository: HeatingStatsRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.heatingStatsRepository
        self.heatingStatsData = HeatingStatsData()
        
        Task {
            self.repository.heatingStatsFlow.collect(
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
            print("HeatingGetDailyStatsData: Error: \(error)")
        }
    }
    
    private func handleResult(_ result: DataFetchResult<NSArray>) {
        if let success = result as? DataFetchResultSuccess<NSArray> {
            if let items = success.data as? [HeatingStatsEntry] {
                self.mapEntries(items)
            }
        }
    }
    
    private func mapEntries(_ items: [HeatingStatsEntry]) {
        var ambientSeries = [DailyStatsDataPoint]()
        var waterSeries = [DailyStatsDataPoint]()
        var energySeries = [DailyStatsDataPoint]()
        
        for item in items {
            let date = Date(timeIntervalSince1970: Double(item.timestamp) / 1000.0)
            ambientSeries.append(DailyStatsDataPoint(date: date, dailyStatsValue: item.ambientTemperatureAverage))
            waterSeries.append(DailyStatsDataPoint(date: date, dailyStatsValue: item.waterTemperatureAverage))
            energySeries.append(DailyStatsDataPoint(date: date, dailyStatsValue: item.energy))
        }
        
        self.heatingStatsData = HeatingStatsData(
            ambientTemperatureDailyStatsDataSeries: ambientSeries,
            waterTemperatureDailyStatsDataSeries: waterSeries,
            energyDailyStatsDataSeries: energySeries
        )
    }
}


#if DEBUG
class HeatingDailyStatsMockData: HeatingDailyStatsDataProvider {
    // Conformance to HeatingDailyStatsDataProvider
    var heatingStatsData: HeatingStatsData //
    
    init() {
        // Initialize with empty data container first
        self.heatingStatsData = HeatingStatsData()
        
        // Populate mock data for previews
        self.generateMockData()
    }
    
    /// Conformance to HeatingDailyStatsDataProvider protocol
    func loadData() async {
        // Mocking a slight delay to simulate network latency
        try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        generateMockData()
    }
    
    private func generateMockData() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        // Safely parse mock dates
        let day1 = dateFormatter.date(from: "2023-10-01") ?? Date()
        let day2 = dateFormatter.date(from: "2023-10-02") ?? Date()
        let day3 = dateFormatter.date(from: "2023-10-03") ?? Date()
        let day4 = dateFormatter.date(from: "2023-10-04") ?? Date()
        
        // Create Data Points directly using the refactored model
        let ambientSeries = [
            DailyStatsDataPoint(date: day1, dailyStatsValue: 24.0),
            DailyStatsDataPoint(date: day2, dailyStatsValue: 24.5),
            DailyStatsDataPoint(date: day3, dailyStatsValue: 24.2),
            DailyStatsDataPoint(date: day4, dailyStatsValue: 24.4)
        ]
        
        let waterSeries = [
            DailyStatsDataPoint(date: day1, dailyStatsValue: 26.0),
            DailyStatsDataPoint(date: day2, dailyStatsValue: 25.1),
            DailyStatsDataPoint(date: day3, dailyStatsValue: 25.3),
            DailyStatsDataPoint(date: day4, dailyStatsValue: 25.0)
        ]
        
        let energySeries = [
            DailyStatsDataPoint(date: day1, dailyStatsValue: 1.0),
            DailyStatsDataPoint(date: day2, dailyStatsValue: 0.9),
            DailyStatsDataPoint(date: day3, dailyStatsValue: 1.2),
            DailyStatsDataPoint(date: day4, dailyStatsValue: 0.0)
        ]
        
        // Update the published object to trigger view refresh
        self.heatingStatsData = HeatingStatsData(
            ambientTemperatureDailyStatsDataSeries: ambientSeries,
            waterTemperatureDailyStatsDataSeries: waterSeries,
            energyDailyStatsDataSeries: energySeries
        )
    }
}
#endif
