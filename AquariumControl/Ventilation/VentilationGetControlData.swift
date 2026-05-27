//
//  VentilationGetControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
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
import SharedAquariumControl
import Observation

@Observable
@MainActor
class VentilationGetControlData: VentilationControlDataProvider {
    // Store the list directly
    var ventilationControlData: [VentilationControlData] = []
    
    // Computed properties mapped to the first element (or defaults)
    var ventilationSwitchOnTemperature: Double {
        get { ventilationControlData.first?.ventilationSetVals.ventilationSwitchOnTemp ?? -10.0 }
        set {
            if !ventilationControlData.isEmpty {
                ventilationControlData[0].ventilationSetVals.ventilationSwitchOnTemp = newValue
            } else {
                // If empty, creating a placeholder to allow UI binding is optional but tricky.
                // Usually we wait for data load.
            }
        }
    }
    
    var ventilationSwitchOffTemperature: Double {
        get { ventilationControlData.first?.ventilationSetVals.ventilationSwitchOffTemp ?? 10.0 }
        set {
            if !ventilationControlData.isEmpty {
                ventilationControlData[0].ventilationSetVals.ventilationSwitchOffTemp = newValue
            }
        }
    }

    private let serverProfile: SharedAquariumControl.ControllerProfile?

    init(serverProfile: SharedAquariumControl.ControllerProfile?) {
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
