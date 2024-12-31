//
//  VentilationControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import Foundation

struct VentilationControlData {
    var ventilationSwitchOnTemp: Double
    var ventilationSwitchOffTemp: Double
    
    init(ventilationControlStringData: VentilationControlStringData) {
        self.ventilationSwitchOnTemp = Double(ventilationControlStringData.ventilationSwitchOnTemp) ?? -10.0
        self.ventilationSwitchOffTemp = Double(ventilationControlStringData.ventilationSwitchOffTemp) ?? 10.0
    }
    
    init(ventilationSwitchOnTemp: Double, ventilationSwitchOffTemp: Double) {
        self.ventilationSwitchOnTemp = ventilationSwitchOnTemp
        self.ventilationSwitchOffTemp = ventilationSwitchOffTemp
    }
}
