//
//  HeatingDailyStatsDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

protocol HeatingStatsDataProtocol: ObservableObject {
    nonisolated var ambientTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    nonisolated var ambientTemperatureDailyStatsDataSeriesName: String { get }
    nonisolated var ambientTemperatureDailyStatsDataSeriesXUnit: String { get }
    nonisolated var ambientTemperatureDailyStatsDataSeriesYUnit: String { get }
    
    nonisolated var waterTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    nonisolated var waterTemperatureDailyStatsDataSeriesName: String { get }
    nonisolated var waterTemperatureDailyStatsDataSeriesXUnit: String { get }
    nonisolated var waterTemperatureDailyStatsDataSeriesYUnit: String { get }
    
    nonisolated var energyDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    nonisolated var energyDailyStatsDataSeriesName: String { get }
    nonisolated var energyDailyStatsDataSeriesXUnit: String { get }
    nonisolated var energyDailyStatsDataSeriesYUnit: String { get }
    
    nonisolated var temperatureYScale: [Double] { get }
    nonisolated var energyYScale: [Double] { get }
}
