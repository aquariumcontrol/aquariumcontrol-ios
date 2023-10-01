//
//  HeatingDailyStatsDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

protocol HeatingStatsDataProvider: ObservableObject {
    var ambientTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    var ambientTemperatureDailyStatsDataSeriesName: String { get }
    var ambientTemperatureDailyStatsDataSeriesXUnit: String { get }
    var ambientTemperatureDailyStatsDataSeriesYUnit: String { get }
    
    var waterTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    var waterTemperatureDailyStatsDataSeriesName: String { get }
    var waterTemperatureDailyStatsDataSeriesXUnit: String { get }
    var waterTemperatureDailyStatsDataSeriesYUnit: String { get }
    
    var energyDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    var energyDailyStatsDataSeriesName: String { get }
    var energyDailyStatsDataSeriesXUnit: String { get }
    var energyDailyStatsDataSeriesYUnit: String { get }
    
    var temperatureYScale: [Double] { get }
    var energyYScale: [Double] { get }
}
