//
//  HeatingStatsData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
//

import Foundation

class HeatingStatsData: HeatingStatsDataProvider {
    var ambientTemperatureDailyStatsDataSeries: [DailyStatsDataPoint]
    let ambientTemperatureDailyStatsDataSeriesName = "Avg. ambient temperature"
    let ambientTemperatureDailyStatsDataSeriesXUnit = "Date"
    let ambientTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    var waterTemperatureDailyStatsDataSeries: [DailyStatsDataPoint]
    let waterTemperatureDailyStatsDataSeriesName = "Avg. water temperature"
    let waterTemperatureDailyStatsDataSeriesXUnit = "Date"
    let waterTemperatureDailyStatsDataSeriesYUnit = "°C"
    
    var energyDailyStatsDataSeries: [DailyStatsDataPoint]
    let energyDailyStatsDataSeriesName = "Energy consumption"
    let energyDailyStatsDataSeriesXUnit = "Date"
    let energyDailyStatsDataSeriesYUnit = "kWh"
    
    // default values for numeric scales
    var temperatureYScale = [20.0, 30.0]
    var energyYScale = [0.0, 1.0]

    init(ambientTemperatureDailyStatsDataSeries: [DailyStatsDataPoint], waterTemperatureDailyStatsDataSeries: [DailyStatsDataPoint], energyDailyStatsDataSeries: [DailyStatsDataPoint]) {
        self.ambientTemperatureDailyStatsDataSeries = ambientTemperatureDailyStatsDataSeries
        self.waterTemperatureDailyStatsDataSeries = waterTemperatureDailyStatsDataSeries
        self.energyDailyStatsDataSeries = energyDailyStatsDataSeries

        let ambientTemperatureDailyStatsMax = ambientTemperatureDailyStatsDataSeries.max { $0.dailyStatsValue < $1.dailyStatsValue }?.dailyStatsValue
        let ambientTemperatureDailyStatsMin = ambientTemperatureDailyStatsDataSeries.max { $0.dailyStatsValue > $1.dailyStatsValue }?.dailyStatsValue
        let waterTemperatureDailyStatsMax = waterTemperatureDailyStatsDataSeries.max { $0.dailyStatsValue < $1.dailyStatsValue }?.dailyStatsValue
        let waterTemperatureDailyStatsMin = waterTemperatureDailyStatsDataSeries.max { $0.dailyStatsValue > $1.dailyStatsValue }?.dailyStatsValue
        let energyDailyStatsMax = energyDailyStatsDataSeries.max { $0.dailyStatsValue < $1.dailyStatsValue }?.dailyStatsValue
        let energyDailyStatsMin = energyDailyStatsDataSeries.max { $0.dailyStatsValue > $1.dailyStatsValue }?.dailyStatsValue

        temperatureYScale[0] = min(ambientTemperatureDailyStatsMin ?? 20.0, waterTemperatureDailyStatsMin ?? 20.0)
        temperatureYScale[1] = max(ambientTemperatureDailyStatsMax ?? 30.0, waterTemperatureDailyStatsMax ?? 30.0)

        energyYScale[0] = energyDailyStatsMin ?? 0.0
        energyYScale[1] = energyDailyStatsMax ?? 1.0
    }
    
    init() {
        self.ambientTemperatureDailyStatsDataSeries = [DailyStatsDataPoint]()
        self.waterTemperatureDailyStatsDataSeries = [DailyStatsDataPoint]()
        self.energyDailyStatsDataSeries = [DailyStatsDataPoint]()
    }
}
