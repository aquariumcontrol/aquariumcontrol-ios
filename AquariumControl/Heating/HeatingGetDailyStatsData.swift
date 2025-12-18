//
//  HeatingGetDailyStatsData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.01.2025.
//

import Foundation

@MainActor
class HeatingGetDailyStatsData: HeatingDailyStatsDataProvider {
    @Published var heatingStatsData: HeatingStatsData
    
    private let serverProfile: ServerProfile?
    
    init(serverProfile: ServerProfile?) {
        self.serverProfile = serverProfile
        self.heatingStatsData = HeatingStatsData() // Start with empty data
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
        
        do {
            // 1. Fetch raw data from API
            // Action: load_heating_stats
            let rawData = try await GetData().decodedAsync(
                [HeatingDailyStatsData].self,
                serverProfile: serverProfile,
                action: "load_heating_stats"
            )
            
            // 2. Map raw data to Chart Series
            var ambientSeries = [DailyStatsDataPoint]()
            var waterSeries = [DailyStatsDataPoint]()
            var energySeries = [DailyStatsDataPoint]()
            
            for item in rawData {
                ambientSeries.append(DailyStatsDataPoint(date: item.date, dailyStatsValue: item.ambientTempAverage))
                waterSeries.append(DailyStatsDataPoint(date: item.date, dailyStatsValue: item.waterTempAverage))
                energySeries.append(DailyStatsDataPoint(date: item.date, dailyStatsValue: item.energy))
            }
            
            // 3. Update the published object
            // This triggers the view update
            self.heatingStatsData = HeatingStatsData(
                ambientTemperatureDailyStatsDataSeries: ambientSeries,
                waterTemperatureDailyStatsDataSeries: waterSeries,
                energyDailyStatsDataSeries: energySeries
            )
            
        } catch {
            print("HeatingGetDailyStatsData: Error loading stats: \(error)")
        }
    }
}
