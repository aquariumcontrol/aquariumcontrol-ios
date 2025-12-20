//
//  HeatingStatsData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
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

class HeatingStatsData: HeatingStatsDataProtocol {
    
    // MARK: - Data Series
    var ambientTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] = []
    let ambientTemperatureDailyStatsDataSeriesName = "Avg. ambient temperature"
    let ambientTemperatureDailyStatsDataSeriesXUnit = "Date"
    let ambientTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    var waterTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] = []
    let waterTemperatureDailyStatsDataSeriesName = "Avg. water temperature"
    let waterTemperatureDailyStatsDataSeriesXUnit = "Date"
    let waterTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    var energyDailyStatsDataSeries: [DailyStatsDataPoint] = []
    let energyDailyStatsDataSeriesName = "Energy consumption"
    let energyDailyStatsDataSeriesXUnit = "Date"
    let energyDailyStatsDataSeriesYUnit = "kWh"
    
    // MARK: - Scales
    var temperatureYScale: [Double] = [20.0, 30.0]
    var energyYScale: [Double] = [0.0, 1.0]

    // Default Init (Empty)
    init() {}

    // Init with Data
    init(ambientTemperatureDailyStatsDataSeries: [DailyStatsDataPoint],
         waterTemperatureDailyStatsDataSeries: [DailyStatsDataPoint],
         energyDailyStatsDataSeries: [DailyStatsDataPoint]) {
        
        self.ambientTemperatureDailyStatsDataSeries = ambientTemperatureDailyStatsDataSeries
        self.waterTemperatureDailyStatsDataSeries = waterTemperatureDailyStatsDataSeries
        self.energyDailyStatsDataSeries = energyDailyStatsDataSeries

        // Calculate dynamic scales based on data min/max
        let allTemps = (ambientTemperatureDailyStatsDataSeries + waterTemperatureDailyStatsDataSeries).map { $0.dailyStatsValue }
        let allEnergy = energyDailyStatsDataSeries.map { $0.dailyStatsValue }
        
        if let minTemp = allTemps.min(), let maxTemp = allTemps.max() {
            // Add slight buffer to scales
            temperatureYScale = [floor(minTemp - 1), ceil(maxTemp + 1)]
        }
        
        if let maxEnergy = allEnergy.max() {
            energyYScale = [0.0, ceil(maxEnergy + 0.5)]
        }
    }
}
