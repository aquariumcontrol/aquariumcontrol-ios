//
//  SchedulePostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 23.09.23.
//

import Foundation

enum SchedulePostLabel: String {
    case ballingStartTime = "BallingRangeStartTime"
    case ballingStopTime = "BallingRangeFinishTime"
    case ballingIsActive = "BallingRangeIsActive"
    case refillStartTime = "RefillRangeStartTime"
    case refillStopTime = "RefillRangeFinishTime"
    case refillIsActive = "RefillRangeIsActive"
    case ventilationStartTime = "VentilationRangeStartTime"
    case ventilationStopTime = "VentilationRangeFinishTime"
    case ventilationIsActive = "VentilationRangeIsActive"
    case heatingStartTime = "HeatingRangeStartTime"
    case heatingStopTime = "HeatingRangeFinishTime"
    case heatingIsActive = "HeatingRangeIsActive"
}

@MainActor class SchedulePostData: ObservableObject {
    
    func completionHandler() {
        // don't need to wait for anything to complete
    }
    
    init(serverProfile: ServerProfile?, ballingScheduleData: ScheduleData, refillScheduleData: ScheduleData, ventilationScheduleData: ScheduleData, heatingScheduleData: ScheduleData) {
        let subPage = "updateSchedule.php"
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "HH:mm:ss"

        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            SchedulePostLabel.ballingStartTime.rawValue: dateFormatter.string(from: ballingScheduleData.startTime),
            SchedulePostLabel.ballingStopTime.rawValue: dateFormatter.string(from: ballingScheduleData.stopTime),
            SchedulePostLabel.ballingIsActive.rawValue: ballingScheduleData.isActive ? "1" : "0",
            SchedulePostLabel.refillStartTime.rawValue: dateFormatter.string(from: refillScheduleData.startTime),
            SchedulePostLabel.refillStopTime.rawValue: dateFormatter.string(from: refillScheduleData.stopTime),
            SchedulePostLabel.refillIsActive.rawValue: refillScheduleData.isActive ? "1" : "0",
            SchedulePostLabel.ventilationStartTime.rawValue: dateFormatter.string(from: ventilationScheduleData.startTime),
            SchedulePostLabel.ventilationStopTime.rawValue: dateFormatter.string(from: ventilationScheduleData.stopTime),
            SchedulePostLabel.ventilationIsActive.rawValue: ventilationScheduleData.isActive ? "1" : "0",
            SchedulePostLabel.heatingStartTime.rawValue: dateFormatter.string(from: heatingScheduleData.startTime),
            SchedulePostLabel.heatingStopTime.rawValue: dateFormatter.string(from: heatingScheduleData.stopTime),
            SchedulePostLabel.heatingIsActive.rawValue: heatingScheduleData.isActive ? "1" : "0"
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
