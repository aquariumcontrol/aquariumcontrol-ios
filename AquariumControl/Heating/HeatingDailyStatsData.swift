//
//  HeatingDailyStatsData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
//

import Foundation

struct HeatingDailyStatsData {
 
    var date: Date
    var energy: Double
    var ambientTempAverage: Double
    var waterTempAverage: Double
    var heatingControlRuntime: Int
    
    init(heatingDailyStatsStringData: HeatingDailyStatsStringData, dateFormatter: DateFormatter) {
        date = dateFormatter.date(from: heatingDailyStatsStringData.Date) ?? Date()
        energy = Double(heatingDailyStatsStringData.Energy) ?? 0.0
        ambientTempAverage = Double(heatingDailyStatsStringData.AmbientTempAverage) ?? 25.0
        waterTempAverage = Double(heatingDailyStatsStringData.WaterTempAverage) ?? 26.0
        heatingControlRuntime = Int(heatingDailyStatsStringData.HeatingControlRuntime) ?? (3600 * 24)
        //print("HeatingDailyStatsData: Created instance with date=\(dateFormatter.string(from: date)), ambientTempAverage=\(ambientTempAverage), waterTempAverage=\(waterTempAverage), energy=\(energy)")
    }
}
