//
//  HeatingDailyStatsDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

protocol HeatingStatsDataProtocol: ObservableObject {
    @MainActor var ambientTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    @MainActor var ambientTemperatureDailyStatsDataSeriesName: String { get }
    @MainActor var ambientTemperatureDailyStatsDataSeriesXUnit: String { get }
    @MainActor var ambientTemperatureDailyStatsDataSeriesYUnit: String { get }
    
    @MainActor var waterTemperatureDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    @MainActor var waterTemperatureDailyStatsDataSeriesName: String { get }
    @MainActor var waterTemperatureDailyStatsDataSeriesXUnit: String { get }
    @MainActor var waterTemperatureDailyStatsDataSeriesYUnit: String { get }
    
    @MainActor var energyDailyStatsDataSeries: [DailyStatsDataPoint] { get set }
    @MainActor var energyDailyStatsDataSeriesName: String { get }
    @MainActor var energyDailyStatsDataSeriesXUnit: String { get }
    @MainActor var energyDailyStatsDataSeriesYUnit: String { get }
    
    @MainActor var temperatureYScale: [Double] { get }
    @MainActor var energyYScale: [Double] { get }
}
