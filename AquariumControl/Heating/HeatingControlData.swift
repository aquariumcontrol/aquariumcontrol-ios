//
//  HeatingControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

struct HeatingControlData {
    var heatingSwitchOnTemp: Double
    var heatingSwitchOffTemp: Double
    
    init(heatingControlStringData: HeatingControlStringData) {
        self.heatingSwitchOnTemp = Double(heatingControlStringData.heatingSwitchOnTemp) ?? -10.0
        self.heatingSwitchOffTemp = Double(heatingControlStringData.heatingSwitchOffTemp) ?? 10.0
    }
    
    init(heatingSwitchOnTemp: Double, heatingSwitchOffTemp: Double) {
        self.heatingSwitchOnTemp = heatingSwitchOnTemp
        self.heatingSwitchOffTemp = heatingSwitchOffTemp
    }
}
