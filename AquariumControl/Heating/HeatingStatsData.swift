//
//  HeatingStatsData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
//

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
