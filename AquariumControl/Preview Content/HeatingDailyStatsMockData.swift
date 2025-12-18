//
//  HeatingDailyStatsMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

@MainActor
class HeatingDailyStatsMockData: ObservableObject, HeatingDailyStatsDataProvider {
    // Conformance to HeatingDailyStatsDataProvider
    @Published var heatingStatsData: HeatingStatsData //
    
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
