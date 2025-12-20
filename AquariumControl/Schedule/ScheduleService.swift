//
//  ScheduleService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.01.2025.
//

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
