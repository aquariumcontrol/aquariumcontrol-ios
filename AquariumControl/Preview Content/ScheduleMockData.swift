//
//  ScheduleMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//
//  Mock data for preview/test cases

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
