//
//  ScheduleData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import Foundation

struct ScheduleData: Codable, Identifiable {
    let id = UUID()
    var scheduleType: ScheduleType
    var startTime: Date
    var stopTime: Date
    var isActive: Bool
    
    // Map JSON keys (camelCase from API)
    enum CodingKeys: String, CodingKey {
        case scheduleType = "scheduleType"
        case startTime = "startTime"
        case stopTime = "stopTime"
        case isActive = "isActive"
    }

    static let timeFormatter: DateFormatter = {
            let formatter = DateFormatter()
            formatter.dateFormat = "HH:mm:ss"
            formatter.locale = Locale(identifier: "en_US_POSIX") // Ensures 24h format regardless of user settings
            formatter.timeZone = TimeZone(abbreviation: "UTC")
            return formatter
        }()

    // Custom Decoder to handle Time Strings and Boolean Strings
    init(from decoder: Decoder) throws {
        
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // 1. Decode Type
        self.scheduleType = try container.decode(ScheduleType.self, forKey: .scheduleType)
        
        // 2. Decode Time (HH:mm:ss)
        let startStr = try container.decode(String.self, forKey: .startTime)
        self.startTime = ScheduleData.timeFormatter.date(from: startStr) ?? ScheduleData.timeFormatter.date(from: "00:00:00")!
        
        let stopStr = try container.decode(String.self, forKey: .stopTime)
        self.stopTime = ScheduleData.timeFormatter.date(from: stopStr) ?? ScheduleData.timeFormatter.date(from: "23:59:59")!
        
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
    
    static func unknown() -> ScheduleData {
        return ScheduleData(
            scheduleType: .unknown,
            startTime: referenceDate(hour: 0, minute: 0),
            stopTime: referenceDate(hour: 23, minute: 59),
            isActive: false
        )
    }

    /// Internal helper to create a date for a specific time in UTC without using a string formatter
    private static func referenceDate(hour: Int, minute: Int) -> Date {
        var components = DateComponents()
        components.hour = hour
        components.minute = minute
        components.second = 0
        components.timeZone = TimeZone(abbreviation: "UTC")
        return Calendar.current.date(from: components) ?? Date()
    }
}
