//
//  VentilationControlMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//
//  Mock data for preview/test cases

import Foundation

class VentilationControlMockData: VentilationControlDataProvider {
    var ventilationSwitchOnTemp = Double(28.0)
    var ventilationSwitchOffTemp = Double(27.5)
    var ventilationControlData = [VentilationControlData]()
    
    init() {
        ventilationControlData.append(VentilationControlData(ventilationSwitchOnTemp: ventilationSwitchOnTemp, ventilationSwitchOffTemp: ventilationSwitchOffTemp))
    }
}
