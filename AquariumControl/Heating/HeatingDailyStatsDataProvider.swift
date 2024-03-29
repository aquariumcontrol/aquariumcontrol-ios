//
//  HeatingGetDailyStatsDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

protocol HeatingDailyStatsDataProvider: ObservableObject {
    @MainActor var heatingDailyStatsStringData: [HeatingDailyStatsStringData] { get set }
    @MainActor var heatingDailyStatsData: [HeatingDailyStatsData] { get set }
    @MainActor var heatingStatsData: HeatingStatsData { get set }
}
