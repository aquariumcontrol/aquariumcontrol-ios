//
//  ScheduleUiData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.05.26.
//

/*
 * Copyright 2025 Uwe Martin
 * 
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in this Software without restriction, including without limitation the rights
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
import SharedAquariumControl

/// A structured representation of schedule data for the UI.
struct ScheduleUiData: Identifiable, Equatable {
    /// A unique identifier for the schedule data instance.
    let id = UUID()
    
    /// The type of the schedule.
    var scheduleType: SharedAquariumControl.ScheduleType
    
    /// The start time for the schedule.
    var startTime: Date
    
    /// The stop time for the schedule.
    var stopTime: Date
    
    /// A Boolean value indicating whether the schedule limitation is active.
    var isActive: Bool

    /// Initializes a new instance of `ScheduleUiData` with the specified parameters.
    ///
    /// - Parameters:
    ///   - scheduleType: The type of the schedule.
    ///   - startTime: The start time for the schedule.
    ///   - stopTime: The stop time for the schedule.
    ///   - isActive: A Boolean value indicating whether the schedule limitation is active.
    init(scheduleType: SharedAquariumControl.ScheduleType, startTime: Date, stopTime: Date, isActive: Bool) {
        self.scheduleType = scheduleType
        self.startTime = startTime
        self.stopTime = stopTime
        self.isActive = isActive
    }
    
    /// Creates a default "unknown" or empty representation of `ScheduleUiData`.
    ///
    /// - Returns: A new `ScheduleUiData` instance with default values (00:00 to 23:59).
    static func unknown() -> ScheduleUiData {
        return ScheduleUiData(
            scheduleType: .balling,
            startTime: referenceDate(hour: 0, minute: 0),
            stopTime: referenceDate(hour: 23, minute: 59),
            isActive: false
        )
    }

    /// Creates a reference `Date` for a given hour and minute in the UTC time zone.
    ///
    /// - Parameters:
    ///   - hour: The hour of the day (0-23).
    ///   - minute: The minute of the hour (0-59).
    /// - Returns: A `Date` object representing the specified time.
    private static func referenceDate(hour: Int, minute: Int) -> Date {
        var components = DateComponents()
        components.hour = hour
        components.minute = minute
        components.second = 0
        components.timeZone = TimeZone(abbreviation: "UTC")
        return Calendar.current.date(from: components) ?? Date()
    }
}
