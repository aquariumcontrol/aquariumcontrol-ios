//
//  ScheduleGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

import Foundation

@MainActor class ScheduleGetData: ObservableObject {
    @Published var scheduleStringData: [ScheduleStringData]
    @Published var scheduleData: [ScheduleData]
    
    func setScheduleData(scheduleData: [ScheduleData]) {
        self.scheduleData = scheduleData
    }
    
    init(serverProfile: ServerProfile?) {
        guard
            let serverProfile = serverProfile
        else {
            scheduleStringData = [ScheduleStringData]()
            scheduleData = [ScheduleData]()
            print ("ScheduleGetData: Invalid server profile.")
            return
        }
        
        let subPage = "getSchedule.php"
        
        self.scheduleData = [ScheduleData]()
        self.scheduleStringData = [ScheduleStringData]()
        
        GetData().decoded([ScheduleStringData].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempScheduleData = [ScheduleData]()
                        
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "HH:mm:ss"

            for stringSample in data {
                tempScheduleData.append(ScheduleData(scheduleStringData: stringSample, dateFormatter: dateFormatter))
            }
            Task {
                self.setScheduleData(scheduleData:tempScheduleData)
            }
        }
    }
}
