//
//  HeatingGetDailyStatsDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

protocol HeatingDailyStatsDataProvider: ObservableObject {
    nonisolated var heatingDailyStatsStringData: [HeatingDailyStatsStringData] { get set }
    nonisolated var heatingDailyStatsData: [HeatingDailyStatsData] { get set }
    nonisolated var heatingStatsData: HeatingStatsData { get set }
}
