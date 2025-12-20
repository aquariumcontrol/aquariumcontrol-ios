//
//  ScheduleGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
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

@MainActor class ScheduleGetData: ScheduleDataProvider {
    @Published var scheduleData: [ScheduleData] = []
    
    // Individual properties for UI binding
    @Published var scheduleBalling: ScheduleData
    @Published var scheduleRefill: ScheduleData
    @Published var scheduleVentilation: ScheduleData
    @Published var scheduleHeating: ScheduleData
    
    private let serverProfile: ServerProfile?
    
    init(serverProfile: ServerProfile?) {
        self.serverProfile = serverProfile
        
        // Initialize with default/unknown values
        self.scheduleBalling = ScheduleData.unknown()
        self.scheduleRefill = ScheduleData.unknown()
        self.scheduleVentilation = ScheduleData.unknown()
        self.scheduleHeating = ScheduleData.unknown()
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
        
        do {
            // Action: load_schedule
            let fetchedData = try await GetData().decodedAsync(
                [ScheduleData].self,
                serverProfile: serverProfile,
                action: "load_actuator_schedule"
            )
            
            self.scheduleData = fetchedData
            
            // Map array to properties
            for schedule in fetchedData {
                switch schedule.scheduleType {
                case .balling: self.scheduleBalling = schedule
                case .refill: self.scheduleRefill = schedule
                case .ventilation: self.scheduleVentilation = schedule
                case .heating: self.scheduleHeating = schedule
                case .unknown: break
                }
            }
            
        } catch {
            print("ScheduleGetData: Error loading data: \(error)")
        }
    }
}
