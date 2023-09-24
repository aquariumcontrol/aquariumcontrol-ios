//
//  DailyStatsDataPoint.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
//

import Foundation

struct DailyStatsDataPoint {
    var date: Date
    var dailyStatsValue: Double
    
    init(date: Date, dailyStatsValue: Double) {
        self.date = date
        self.dailyStatsValue = dailyStatsValue
        
        //let dateFormatter = DateFormatter()
        //dateFormatter.dateFormat = "yyyy-MM-dd"
        //print("DailyStatsDatapoint: Creating stats data point with date=\(dateFormatter.string(from: date)) and dailyStatsValue=\(dailyStatsValue)")
    }
}
