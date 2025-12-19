//
//  ScheduleService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.01.2025.
//

import Foundation

enum ScheduleService {
    
    enum ScheduleError: Error {
        case invalidProfile
        case serverError(String)
    }

    /// Updates the schedule for all devices
    static func updateSchedule(
        serverProfile: ServerProfile?,
        balling: ScheduleData,
        refill: ScheduleData,
        ventilation: ScheduleData,
        heating: ScheduleData
    ) async throws {
        
        guard let serverProfile = serverProfile else {
            throw ScheduleError.invalidProfile
        }
        
        let df = DateFormatter.defaultDisplayFormatter
        
        // Construct the flat parameter list expected by updateSchedule.php (or 'update_schedule' action)
        // Matching keys from original SchedulePostLabel
        let parameters: [String: Any] = [
            ScheduleApiParameter.ballingRangeStartTime.rawValue: df.string(from: balling.startTime),
            ScheduleApiParameter.ballingRangeFinishTime.rawValue: df.string(from: balling.stopTime),
            ScheduleApiParameter.ballingRangeIsActive.rawValue: balling.isActive ? "1" : "0",
            
            ScheduleApiParameter.refillRangeStartTime.rawValue: df.string(from: refill.startTime),
            ScheduleApiParameter.refillRangeFinishTime.rawValue: df.string(from: refill.stopTime),
            ScheduleApiParameter.refillRangeIsActive.rawValue: refill.isActive ? "1" : "0",
            
            ScheduleApiParameter.ventilationRangeStartTime.rawValue: df.string(from: ventilation.startTime),
            ScheduleApiParameter.ventilationRangeFinishTime.rawValue: df.string(from: ventilation.stopTime),
            ScheduleApiParameter.ventilationRangeIsActive.rawValue: ventilation.isActive ? "1" : "0",
            
            ScheduleApiParameter.heatingRangeStartTime.rawValue: df.string(from: heating.startTime),
            ScheduleApiParameter.heatingRangeFinishTime.rawValue: df.string(from: heating.stopTime),
            ScheduleApiParameter.heatingRangeIsActive.rawValue: heating.isActive ? "1" : "0"
        ]
        
        // Send request
        try await PostData.send(
            serverProfile: serverProfile,
            action: "update_actuator_schedule",
            parameters: parameters
        )
    }
}
