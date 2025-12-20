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
