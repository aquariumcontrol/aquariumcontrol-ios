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
    var heatingSwitchOnTemp: Double {
        get { heatingControlData.first?.heatingSwitchOnTemp ?? -10.0 }
        set {
            if !heatingControlData.isEmpty {
                heatingControlData[0].heatingSwitchOnTemp = newValue
            } else {
                // If empty, creating a placeholder to allow UI binding is optional but tricky.
                // Usually we wait for data load.
            }
        }
    }
    
    var heatingSwitchOffTemp: Double {
        get { heatingControlData.first?.heatingSwitchOffTemp ?? 10.0 }
        set {
            if !heatingControlData.isEmpty {
                heatingControlData[0].heatingSwitchOffTemp = newValue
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
