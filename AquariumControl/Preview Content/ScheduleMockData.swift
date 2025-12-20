//
//  ScheduleMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//
//  Mock data for preview/test cases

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

@MainActor
class ScheduleMockData: ObservableObject, ScheduleDataProvider {
    @Published var scheduleData: [ScheduleData] = []
    
    // Individual properties for UI binding as required by the protocol
    @Published var scheduleBalling: ScheduleData
    @Published var scheduleRefill: ScheduleData
    @Published var scheduleVentilation: ScheduleData
    @Published var scheduleHeating: ScheduleData

    init() {
        // Use the default formatter defined in your project extensions
        let df = DateFormatter.defaultDisplayFormatter
        
        // Helper to safely create dates for mock data
        let createTime = { (timeString: String) -> Date in
            df.date(from: timeString) ?? Date()
        }

        // Initialize concrete ScheduleData objects
        let balling = ScheduleData(
            scheduleType: .balling,
            startTime: createTime("01:00:00"),
            stopTime: createTime("23:00:00"),
            isActive: true
        )
        
        let refill = ScheduleData(
            scheduleType: .refill,
            startTime: createTime("02:00:00"),
            stopTime: createTime("22:00:00"),
            isActive: true
        )
        
        let ventilation = ScheduleData(
            scheduleType: .ventilation,
            startTime: createTime("03:00:00"),
            stopTime: createTime("21:00:00"),
            isActive: false
        )
        
        let heating = ScheduleData(
            scheduleType: .heating,
            startTime: createTime("04:00:00"),
            stopTime: createTime("20:00:00"),
            isActive: true
        )

        // Assign to properties
        self.scheduleBalling = balling
        self.scheduleRefill = refill
        self.scheduleVentilation = ventilation
        self.scheduleHeating = heating
        
        // Populate the collection
        self.scheduleData = [balling, refill, ventilation, heating]
    }
    
    /// Conformance to ScheduleDataProvider protocol
    func loadData() async {
        // No-op for mock data: properties are already initialized in init()
    }
}
