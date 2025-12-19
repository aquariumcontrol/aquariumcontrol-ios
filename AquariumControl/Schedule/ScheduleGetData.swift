//
//  ScheduleGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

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
