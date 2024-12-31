//
//  ScheduleMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//
//  Mock data for preview/test cases

import Foundation

@MainActor class ScheduleMockData: ScheduleDataProvider {
    @Published var scheduleData: [ScheduleData]
    @Published var scheduleBalling: ScheduleData
    @Published var scheduleRefill: ScheduleData
    @Published var scheduleVentilation: ScheduleData
    @Published var scheduleHeating: ScheduleData

    init() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm:ss"
        let scheduleBallingStringData = ScheduleStringData(scheduleType: ScheduleType.balling.rawValue, startTime: "01:00:00", stopTime: "23:00:00", isActive: "1")
        let scheduleRefillStringData = ScheduleStringData(scheduleType: ScheduleType.refill.rawValue, startTime: "02:00:00", stopTime: "22:00:00", isActive: "1")
        let scheduleVentilationStringData = ScheduleStringData(scheduleType: ScheduleType.ventilation.rawValue, startTime: "03:00:00", stopTime: "21:00:00", isActive: "1")
        let scheduleHeatingStringData = ScheduleStringData(scheduleType: ScheduleType.ventilation.rawValue, startTime: "04:00:00", stopTime: "20:00:00", isActive: "1")

        self.scheduleData = [ScheduleData]()
        self.scheduleBalling = ScheduleData(scheduleStringData: scheduleBallingStringData, dateFormatter: dateFormatter)
        self.scheduleRefill = ScheduleData(scheduleStringData: scheduleRefillStringData, dateFormatter: dateFormatter)
        self.scheduleVentilation = ScheduleData(scheduleStringData: scheduleVentilationStringData, dateFormatter: dateFormatter)
        self.scheduleHeating = ScheduleData(scheduleStringData: scheduleHeatingStringData, dateFormatter: dateFormatter)
        self.scheduleData.append(self.scheduleBalling)
        self.scheduleData.append(self.scheduleRefill)
        self.scheduleData.append(self.scheduleVentilation)
        self.scheduleData.append(self.scheduleHeating)
    }
}
