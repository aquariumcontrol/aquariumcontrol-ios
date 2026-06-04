//
//  HeatingGetDailyStatsData.swift
//  AquariumControl
//
// Created by Uwe Martin on 30.09.2023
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

/// A data provider that fetches and maps daily heating statistics.
@Observable
@MainActor
class HeatingGetDailyStatsData: HeatingDailyStatsDataProvider {
    /// The fetched and processed heating statistics data.
    var heatingStatsData: HeatingStatsData
    /// Indicates if a data fetch is currently in progress.
    var isLoading = false
    
    /// The repository used to fetch heating statistics.
    private let repository: HeatingStatsRepository
    
    /// A helper class to manage asynchronous tasks.
    private class TaskManager {
        /// The task currently collecting data from the repository flow.
        var collection: Task<Void, Never>?
        deinit { collection?.cancel() }
    }
    /// An instance of `TaskManager` to handle data collection tasks.
    private let taskManager = TaskManager()

    /// Initializes the data provider.
    /// - Parameters:
    ///   - repository: An optional repository to use for fetching data. If nil, the shared repository from DependencyInjection is used.
    init(repository: HeatingStatsRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.heatingStatsRepository
        self.heatingStatsData = HeatingStatsData()
        
        taskManager.collection = Task { [weak self] in
            guard let repository = self?.repository else { return }
            do {
                try await repository.heatingStatsFlow.collect(
                    collector: FlowCollector<DataFetchResult<NSArray>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    /// Triggers a refresh of the heating statistics data.
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("HeatingGetDailyStatsData: Error: \(error)")
        }
    }
    
    /// Handles the result of a data fetch from the repository.
    /// - Parameters:
    ///   - result: The result of the data fetch, containing either success data, an error, or a loading state.
    private func handleResult(_ result: DataFetchResult<NSArray>) {
        if (result as AnyObject) is DataFetchResultLoading {
            self.isLoading = true
        } else if let success = result as? DataFetchResultSuccess<NSArray> {
            if let items = success.data as? [HeatingStatsEntry] {
                // Perform mapping on background thread
                Task.detached(priority: .userInitiated) { [weak self] in
                    // Map to simple structs (Value types)
                    let ambient = items.map { DailyStatsDataPoint(date: Date(timeIntervalSince1970: Double($0.timestamp) / 1000.0), dailyStatsValue: $0.ambientTemperatureAverage) }
                    let water = items.map { DailyStatsDataPoint(date: Date(timeIntervalSince1970: Double($0.timestamp) / 1000.0), dailyStatsValue: $0.waterTemperatureAverage) }
                    let energy = items.map { DailyStatsDataPoint(date: Date(timeIntervalSince1970: Double($0.timestamp) / 1000.0), dailyStatsValue: $0.energy) }
                    
                    let newStats = HeatingStatsData(
                        ambientTemperatureDailyStatsDataSeries: ambient,
                        waterTemperatureDailyStatsDataSeries: water,
                        energyDailyStatsDataSeries: energy
                    )
                    
                    await MainActor.run { [weak self] in
                        self?.heatingStatsData = newStats
                        self?.isLoading = false
                    }
                }
            } else {
                self.isLoading = false
            }
        } else if (result as AnyObject) is DataFetchResultError {
            self.isLoading = false
        }
    }
}

#if DEBUG
/// A mock data provider for heating daily statistics, used for previews and testing.
@MainActor
@Observable
class HeatingDailyStatsMockData: HeatingDailyStatsDataProvider {
    /// The mock heating statistics data.
    var heatingStatsData: HeatingStatsData
    /// Indicates if a mock data fetch is currently in progress.
    var isLoading = false
    
    /// Initializes the mock data provider with generated data.
    init() {
        self.heatingStatsData = HeatingStatsData()
        self.generateMockData()
    }
    
    /// Simulates loading data by sleeping and then generating mock data.
    func loadData() async {
        self.isLoading = true
        try? await Task.sleep(nanoseconds: 500_000_000)
        generateMockData()
        self.isLoading = false
    }
    
    /// Generates a set of mock data points for ambient temperature, water temperature, and energy consumption.
    private func generateMockData() {
        let day1 = Date().addingTimeInterval(-86400 * 3)
        let day2 = Date().addingTimeInterval(-86400 * 2)
        let day3 = Date().addingTimeInterval(-86400 * 1)
        let day4 = Date()
        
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
        
        self.heatingStatsData = HeatingStatsData(
            ambientTemperatureDailyStatsDataSeries: ambientSeries,
            waterTemperatureDailyStatsDataSeries: waterSeries,
            energyDailyStatsDataSeries: energySeries
        )
    }
}
#endif
