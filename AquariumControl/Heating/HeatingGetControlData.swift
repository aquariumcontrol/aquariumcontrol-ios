//
//  HeatingGetControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import Foundation

@MainActor class HeatingGetControlData: HeatingControlDataProvider {
    // Store the list directly
    @Published var heatingControlData: [HeatingControlData] = []
    
    // Computed properties mapped to the first element (or defaults)
    var heatingSwitchOnTemperature: Double {
        get { heatingControlData.first?.heatingSwitchOnTemperature ?? -10.0 }
        set {
            if !heatingControlData.isEmpty {
                heatingControlData[0].heatingSwitchOnTemperature = newValue
            } else {
                // If empty, creating a placeholder to allow UI binding is optional but tricky.
                // Usually we wait for data load.
            }
        }
    }
    
    var heatingSwitchOffTemperature: Double {
        get { heatingControlData.first?.heatingSwitchOffTemperature ?? 10.0 }
        set {
            if !heatingControlData.isEmpty {
                heatingControlData[0].heatingSwitchOffTemperature = newValue
            }
        }
    }

    private let serverProfile: ServerProfile?

    init(serverProfile: ServerProfile?) {
        self.serverProfile = serverProfile
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
        
        do {
            // Action: load_heating_set_vals
            let fetchedData = try await GetData().decodedAsync(
                [HeatingControlData].self,
                serverProfile: serverProfile,
                action: "load_heating_set_vals"
            )
            self.heatingControlData = fetchedData
            
        } catch {
            print("HeatingGetControlData: Error loading data: \(error)")
        }
    }
}
