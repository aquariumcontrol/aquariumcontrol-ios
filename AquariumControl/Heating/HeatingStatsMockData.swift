//
//  HeatingStatsMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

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
        
        let day1 = dateFormatter.date(from: "2023-10-01")!
        let day2 = dateFormatter.date(from: "2023-10-02")!
        let day3 = dateFormatter.date(from: "2023-10-03")!
        let day4 = dateFormatter.date(from: "2023-10-04")!
               
        ambientTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: day1, dailyStatsValue: 25.0))
        waterTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: day1, dailyStatsValue: 25.5))
        energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: day1, dailyStatsValue: 1.0))
        ambientTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: day2, dailyStatsValue: 24.0))
        waterTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: day2, dailyStatsValue: 25.6))
        energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: day2, dailyStatsValue: 0.8))
        ambientTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: day3, dailyStatsValue: 23.0))
        waterTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: day3, dailyStatsValue: 25.7))
        energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: day3, dailyStatsValue: 0.9))
        ambientTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: day4, dailyStatsValue: 24.0))
        waterTemperatureDailyStatsDataSeries.append(DailyStatsDataPoint(date: day4, dailyStatsValue: 25.6))
        energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: day4, dailyStatsValue: 1.0))
    }
}
