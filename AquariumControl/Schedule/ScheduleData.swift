//
//  ScheduleData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

import Foundation

struct ScheduleData: Codable, Identifiable {
    let id = UUID()
    var scheduleType: ScheduleType
    var startTime: Date
    var stopTime: Date
    var isActive: Bool
    
    // Map JSON keys (camelCase from API)
    enum CodingKeys: String, CodingKey {
        case scheduleType
        case startTime
        case stopTime
        case isActive
    }
    
    // Custom Decoder to handle Time Strings and Boolean Strings
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // 1. Decode Type
        self.scheduleType = try container.decode(ScheduleType.self, forKey: .scheduleType)
        
        // 2. Decode Time (HH:mm:ss)
        let timeFormatter = DateFormatter.defaultDisplayFormatter
        
        if let startStr = try? container.decode(String.self, forKey: .startTime),
           let date = timeFormatter.date(from: startStr) {
            self.startTime = date
        } else {
            self.startTime = timeFormatter.date(from: "00:00:00")!
        }
        
        if let stopStr = try? container.decode(String.self, forKey: .stopTime),
           let date = timeFormatter.date(from: stopStr) {
            self.stopTime = date
        } else {
            self.stopTime = timeFormatter.date(from: "00:00:00")!
        }
        
        // 3. Decode Active (Handle String "1"/"0", Int 1/0, or Bool)
        if let boolVal = try? container.decode(Bool.self, forKey: .isActive) {
            self.isActive = boolVal
        } else if let intVal = try? container.decode(Int.self, forKey: .isActive) {
            self.isActive = (intVal != 0)
        } else if let strVal = try? container.decode(String.self, forKey: .isActive) {
            self.isActive = (strVal == "1" || strVal.lowercased() == "true")
        } else {
            self.isActive = false
        }
    }
    
    // Init for Mocks/Defaults
    init(scheduleType: ScheduleType, startTime: Date, stopTime: Date, isActive: Bool) {
        self.scheduleType = scheduleType
        self.startTime = startTime
        self.stopTime = stopTime
        self.isActive = isActive
    }
    
    // Helper for default empty state
    static func unknown() -> ScheduleData {
        let date = DateFormatter.defaultDisplayFormatter.date(from: "00:00:00")!
        return ScheduleData(scheduleType: .unknown, startTime: date, stopTime: date, isActive: false)
    }
}
