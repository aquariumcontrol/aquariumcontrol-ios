//
//  ScheduleGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

import Foundation

@MainActor class ScheduleGetData: ScheduleDataProvider {
    @Published var scheduleStringData: [ScheduleStringData]
    @Published var scheduleData: [ScheduleData]
    @Published var scheduleBalling: ScheduleData
    @Published var scheduleRefill: ScheduleData
    @Published var scheduleVentilation: ScheduleData
    @Published var scheduleHeating: ScheduleData
    var scheduleUnknown: ScheduleData
    
    private let scheduleStringDataSample = ScheduleStringData(scheduleType: ScheduleType.unknown.rawValue, startTime: "00:00:00", stopTime: "24:00:00", isActive: "1")

    func setScheduleData(scheduleData: [ScheduleData]) {
        self.scheduleData = scheduleData
    }
    
    init(serverProfile: ServerProfile?) {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm:ss"

        guard
            let serverProfile = serverProfile
        else {
            scheduleStringData = [ScheduleStringData]()
            scheduleData = [ScheduleData]()
            self.scheduleBalling = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
            self.scheduleRefill = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
            self.scheduleVentilation = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
            self.scheduleHeating = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
            self.scheduleUnknown = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
            print ("ScheduleGetData: Invalid server profile.")
            return
        }
        
        let subPage = "getSchedule.php"

        // assign temporary values, because final values are assigned in a closure
        self.scheduleData = [ScheduleData]()
        self.scheduleStringData = [ScheduleStringData]()
        self.scheduleBalling = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
        self.scheduleRefill = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
        self.scheduleVentilation = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
        self.scheduleHeating = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
        self.scheduleUnknown = ScheduleData(scheduleStringData: scheduleStringDataSample, dateFormatter: dateFormatter)
        
        GetData().decoded([ScheduleStringData].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempScheduleData = [ScheduleData]()
                        
            for stringSample in data {
                tempScheduleData.append(ScheduleData(scheduleStringData: stringSample, dateFormatter: dateFormatter))
            }
            Task {
                self.setScheduleData(scheduleData:tempScheduleData)
                for schedule in tempScheduleData {
                    switch schedule.scheduleType {
                        case ScheduleType.balling: self.scheduleBalling = schedule
                        case ScheduleType.refill: self.scheduleRefill  = schedule
                        case ScheduleType.ventilation: self.scheduleVentilation = schedule
                        case ScheduleType.heating: self.scheduleHeating = schedule
                        case ScheduleType.unknown: self.scheduleUnknown = schedule
                    }
                }
            }
        }
    }
}
