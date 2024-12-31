//
//  VentilationGetControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import Foundation

@MainActor class VentilationGetControlData: VentilationControlDataProvider {
    @Published var ventilationControlStringData: [VentilationControlStringData]
    @Published var ventilationControlData: [VentilationControlData]
    @Published var ventilationSwitchOnTemp: Double
    @Published var ventilationSwitchOffTemp: Double
    
    func setVentilationControlData(ventilationControlData: [VentilationControlData]) {
        self.ventilationControlData = ventilationControlData
        self.ventilationSwitchOnTemp = ventilationControlData.first!.ventilationSwitchOnTemp
        self.ventilationSwitchOffTemp = ventilationControlData.first!.ventilationSwitchOffTemp
    }

    init(serverProfile: ServerProfile?) {
        guard
            let serverProfile = serverProfile
        else {
            ventilationControlStringData = [VentilationControlStringData]()
            ventilationControlData = [VentilationControlData]()
            ventilationSwitchOnTemp = Double(-10.0)
            ventilationSwitchOffTemp = Double(10.0)
            print ("VentilationGetControlData: Invalid server profile.")
            return
        }
        
        let subPage = "getVentilationSetVals.php"
        
        self.ventilationControlData = [VentilationControlData]()
        self.ventilationControlStringData = [VentilationControlStringData]()
        self.ventilationSwitchOnTemp = Double(-10.0)
        self.ventilationSwitchOffTemp = Double(10.0)
        
        GetData().decoded([VentilationControlStringData].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempVentilationControlData = [VentilationControlData]()
                        
            for stringSample in data {
                tempVentilationControlData.append(VentilationControlData(ventilationControlStringData: stringSample))
            }
            Task {
                self.setVentilationControlData(ventilationControlData: tempVentilationControlData)
            }
        }
    }
}
