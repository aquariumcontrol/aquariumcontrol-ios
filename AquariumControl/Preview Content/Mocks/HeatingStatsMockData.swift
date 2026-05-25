//
//  HeatingStatsMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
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
#if DEBUG
import Foundation
@testable import AquariumControl

class HeatingStatsMockData: HeatingStatsDataProtocol {
    var ambientTemperatureDailyStatsDataSeries = [DailyStatsDataPoint]()
    let ambientTemperatureDailyStatsDataSeriesName = "Avg. ambient temperature"
    let ambientTemperatureDailyStatsDataSeriesXUnit = "Date"
    let ambientTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    var waterTemperatureDailyStatsDataSeries = [DailyStatsDataPoint]()
    let waterTemperatureDailyStatsDataSeriesName = "Avg. water temperature"
    let waterTemperatureDailyStatsDataSeriesXUnit = "Date"
    let waterTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    var energyDailyStatsDataSeries = [DailyStatsDataPoint]()
    let energyDailyStatsDataSeriesName = "Energy consumption"
    let energyDailyStatsDataSeriesXUnit = "Date"
    let energyDailyStatsDataSeriesYUnit = "kWh"
    
    let temperatureYScale = [20.0, 30.0]
    let energyYScale = [0.0, 1.0]

    init() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        // Start date: 2023-10-01
        guard let startDate = dateFormatter.date(from: "2023-10-01") else { return }
        let calendar = Calendar.current

        for i in 0..<90 {
            // Precise date for each day
            guard let date = calendar.date(byAdding: .day, value: i, to: startDate) else { continue }
            
            let dayIndex = Double(i)
            
            // Reproducible variation using trigonometric functions
            // Ambient: fluctuates between 21°C and 27°C
            let ambientValue = 24.0 + 3.0 * sin(dayIndex * 0.2)
            
            // Water: very stable, slight oscillation between 25.2°C and 25.8°C
            let waterValue = 25.5 + 0.3 * cos(dayIndex * 0.15) 
            
            // Energy: oscillates between 0.1 and 0.9 kWh
            let energyValue = 0.5 + 0.4 * sin(dayIndex * 0.25 + 1.5)
            
            ambientTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: date, dailyStatsValue: ambientValue))
            waterTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: date, dailyStatsValue: waterValue))
            energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: date, dailyStatsValue: max(0.0, min(1.0, energyValue))))
        }
    }
}
#endif
