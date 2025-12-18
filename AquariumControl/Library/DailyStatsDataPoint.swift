//
//  DailyStatsDataPoint.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.01.2025.
//

import Foundation

struct DailyStatsDataPoint: Identifiable {
    let id = UUID()
    let date: Date
    let dailyStatsValue: Double
}
