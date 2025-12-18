//
//  VentilationGetControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import Foundation

@MainActor class VentilationGetControlData: VentilationControlDataProvider {
    // Store the list directly
    @Published var ventilationControlData: [VentilationControlData] = []
    
    // Computed properties mapped to the first element (or defaults)
    var ventilationSwitchOnTemp: Double {
        get { ventilationControlData.first?.ventilationSwitchOnTemp ?? -10.0 }
        set {
            if !ventilationControlData.isEmpty {
                ventilationControlData[0].ventilationSwitchOnTemp = newValue
            } else {
                // If empty, creating a placeholder to allow UI binding is optional but tricky.
                // Usually we wait for data load.
            }
        }
    }
    
    var ventilationSwitchOffTemp: Double {
        get { ventilationControlData.first?.ventilationSwitchOffTemp ?? 10.0 }
        set {
            if !ventilationControlData.isEmpty {
                ventilationControlData[0].ventilationSwitchOffTemp = newValue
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
            // Action: load_ventilation_set_vals
            let fetchedData = try await GetData().decodedAsync(
                [VentilationControlData].self,
                serverProfile: serverProfile,
                action: "load_ventilation_set_vals"
            )
            self.ventilationControlData = fetchedData
            
        } catch {
            print("VentilationGetControlData: Error loading data: \(error)")
        }
    }
}
