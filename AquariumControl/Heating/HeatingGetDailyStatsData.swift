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

@Observable
@MainActor
class HeatingGetDailyStatsData: HeatingDailyStatsDataProvider {
    var heatingStatsData: HeatingStatsData
    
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
