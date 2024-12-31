//
//  ScheduleData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

import Foundation

struct ScheduleData {
    var scheduleType: ScheduleType
    var startTime: Date
    var stopTime: Date
    var isActive: Bool
    
    init(scheduleStringData: ScheduleStringData, dateFormatter: DateFormatter) {
        switch scheduleStringData.scheduleType {
            case ScheduleType.balling.rawValue: self.scheduleType = ScheduleType.balling
            case ScheduleType.refill.rawValue: self.scheduleType = ScheduleType.refill
            case ScheduleType.ventilation.rawValue: self.scheduleType = ScheduleType.ventilation
            case ScheduleType.heating.rawValue: self.scheduleType = ScheduleType.heating
        default:
            self.scheduleType = ScheduleType.unknown
        }
        
        startTime = dateFormatter.date(from: scheduleStringData.startTime) ?? Date()
        stopTime = dateFormatter.date(from: scheduleStringData.stopTime) ?? Date()
        isActive = scheduleStringData.isActive == "1" ? true : false
        
        //print("ScheduleData: Created data object for schedule entry \(scheduleStringData.scheduleType) starting at \(scheduleStringData.startTime), stopping at \(scheduleStringData.stopTime), active=\(scheduleStringData.isActive)")
    }
}
