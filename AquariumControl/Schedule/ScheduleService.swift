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
            "BallingRangeStartTime": df.string(from: balling.startTime),
            "BallingRangeFinishTime": df.string(from: balling.stopTime),
            "BallingRangeIsActive": balling.isActive ? "1" : "0",
            
            "RefillRangeStartTime": df.string(from: refill.startTime),
            "RefillRangeFinishTime": df.string(from: refill.stopTime),
            "RefillRangeIsActive": refill.isActive ? "1" : "0",
            
            "VentilationRangeStartTime": df.string(from: ventilation.startTime),
            "VentilationRangeFinishTime": df.string(from: ventilation.stopTime),
            "VentilationRangeIsActive": ventilation.isActive ? "1" : "0",
            
            "HeatingRangeStartTime": df.string(from: heating.startTime),
            "HeatingRangeFinishTime": df.string(from: heating.stopTime),
            "HeatingRangeIsActive": heating.isActive ? "1" : "0"
        ]
        
        // Send request
        try await PostData.send(
            serverProfile: serverProfile,
            subPage: "api.php",
            action: "update_schedule", //
            parameters: parameters
        )
    }
}
