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

/// A class that implements `HeatingStatsDataProtocol` to provide heating statistics data.
class HeatingStatsData: HeatingStatsDataProtocol {
    
    // MARK: - Data Series
    /// The data series for the ambient temperature daily statistics.
    var ambientTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] = []
    /// The name of the ambient temperature daily statistics data series.
    let ambientTemperatureDailyStatsDataSeriesName = "Avg. ambient temperature"
    /// The X-axis unit for the ambient temperature daily statistics.
    let ambientTemperatureDailyStatsDataSeriesXUnit = "Date"
    /// The Y-axis unit for the ambient temperature daily statistics.
    let ambientTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    /// The data series for the water temperature daily statistics.
    var waterTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] = []
    /// The name of the water temperature daily statistics data series.
    let waterTemperatureDailyStatsDataSeriesName = "Avg. water temperature"
    /// The X-axis unit for the water temperature daily statistics.
    let waterTemperatureDailyStatsDataSeriesXUnit = "Date"
    /// The Y-axis unit for the water temperature daily statistics.
    let waterTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    /// The data series for the energy daily statistics.
    var energyDailyStatsDataSeries: [DailyStatsDataPoint] = []
    /// The name of the energy daily statistics data series.
    let energyDailyStatsDataSeriesName = "Energy consumption"
    /// The X-axis unit for the energy daily statistics.
    let energyDailyStatsDataSeriesXUnit = "Date"
    /// The Y-axis unit for the energy daily statistics.
    let energyDailyStatsDataSeriesYUnit = "kWh"
    
    // MARK: - Scales
    /// The Y-axis scale for the temperature chart.
    var temperatureYScale: [Double] = [20.0, 30.0]
    /// The Y-axis scale for the energy chart.
    var energyYScale: [Double] = [0.0, 1.0]

    /// Default initializer.
    init() {}

    /// Initializer with data.
    /// - Parameters:
    ///   - ambientTemperatureDailyStatsDataSeries: The data series for ambient temperature.
    ///   - waterTemperatureDailyStatsDataSeries: The data series for water temperature.
    ///   - energyDailyStatsDataSeries: The data series for energy.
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


#if DEBUG
/// A mock class that implements `HeatingStatsDataProtocol` for testing and previews.
class HeatingStatsMockData: HeatingStatsDataProtocol {
    /// The mock data series for ambient temperature.
    var ambientTemperatureDailyStatsDataSeries = [DailyStatsDataPoint]()
    /// The name of the ambient temperature daily statistics data series.
    let ambientTemperatureDailyStatsDataSeriesName = "Avg. ambient temperature"
    /// The X-axis unit for the ambient temperature daily statistics.
    let ambientTemperatureDailyStatsDataSeriesXUnit = "Date"
    /// The Y-axis unit for the ambient temperature daily statistics.
    let ambientTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    /// The mock data series for water temperature.
    var waterTemperatureDailyStatsDataSeries = [DailyStatsDataPoint]()
    /// The name of the water temperature daily statistics data series.
    let waterTemperatureDailyStatsDataSeriesName = "Avg. water temperature"
    /// The X-axis unit for the water temperature daily statistics.
    let waterTemperatureDailyStatsDataSeriesXUnit = "Date"
    /// The Y-axis unit for the water temperature daily statistics.
    let waterTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    /// The mock data series for energy.
    var energyDailyStatsDataSeries = [DailyStatsDataPoint]()
    /// The name of the energy daily statistics data series.
    let energyDailyStatsDataSeriesName = "Energy consumption"
    /// The X-axis unit for the energy daily statistics.
    let energyDailyStatsDataSeriesXUnit = "Date"
    /// The Y-axis unit for the energy daily statistics.
    let energyDailyStatsDataSeriesYUnit = "kWh"
    
    /// The mock Y-axis scale for the temperature chart.
    let temperatureYScale = [20.0, 30.0]
    /// The mock Y-axis scale for the energy chart.
    let energyYScale = [0.0, 1.0]

    /// Initializer that generates mock data.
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
