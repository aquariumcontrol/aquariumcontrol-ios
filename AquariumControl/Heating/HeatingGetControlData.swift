//
//  HeatingGetControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

@MainActor class HeatingGetControlData: HeatingControlDataProvider {
    @Published var heatingControlStringData: [HeatingControlStringData]
    @Published var heatingControlData: [HeatingControlData]
    @Published var heatingSwitchOnTemp: Double
    @Published var heatingSwitchOffTemp: Double
    
    func setHeatingControlData(heatingControlData: [HeatingControlData]) {
        self.heatingControlData = heatingControlData
        self.heatingSwitchOnTemp = heatingControlData.first!.heatingSwitchOnTemp
        self.heatingSwitchOffTemp = heatingControlData.first!.heatingSwitchOffTemp
    }

    func isEmpty() -> Bool {
        return heatingControlData.isEmpty
    }

    init(serverProfile: ServerProfile?) {
        guard
            let serverProfile = serverProfile
        else {
            heatingControlStringData = [HeatingControlStringData]()
            heatingControlData = [HeatingControlData]()
            heatingSwitchOnTemp = Double(-10.0)
            heatingSwitchOffTemp = Double(10.0)
            print ("HeatingGetControlData: Invalid server profile.")
            return
        }
        
        let subPage = "getHeatingSetVals.php"
        
        self.heatingControlData = [HeatingControlData]()
        self.heatingControlStringData = [HeatingControlStringData]()
        self.heatingSwitchOnTemp = Double(-10.0)
        self.heatingSwitchOffTemp = Double(10.0)
        
        GetData().decoded([HeatingControlStringData].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempHeatingControlData = [HeatingControlData]()
                        
            for stringSample in data {
                tempHeatingControlData.append(HeatingControlData(heatingControlStringData: stringSample))
            }
            Task {
                self.setHeatingControlData(heatingControlData: tempHeatingControlData)
            }
        }
    }
}
