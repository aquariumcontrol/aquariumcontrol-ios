//
//  HeatingControlMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//
//  Mock data for preview/test cases

import Foundation

class HeatingControlMockData: HeatingControlDataProvider {
    var heatingSwitchOnTemp = Double(24.0)
    var heatingSwitchOffTemp = Double(25.5)
    var heatingControlData = [HeatingControlData]()
    
    init() {
        heatingControlData.append(HeatingControlData(heatingSwitchOnTemp: heatingSwitchOnTemp, heatingSwitchOffTemp: heatingSwitchOffTemp))
    }
}
