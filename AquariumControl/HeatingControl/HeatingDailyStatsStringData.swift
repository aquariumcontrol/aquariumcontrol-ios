//
//  HeatingDailyStatsStringData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
//

import Foundation

struct HeatingDailyStatsStringData: Codable {
    var Date: String
    var Energy: String
    var AmbientTempAverage: String
    var WaterTempAverage: String
    var HeatingControlRuntime: String
}
