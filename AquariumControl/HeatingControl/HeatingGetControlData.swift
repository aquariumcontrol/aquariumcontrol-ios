//
//  HeatingGetControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

@MainActor class HeatingGetControlData: ObservableObject {
    @Published var heatingControlStringData: [HeatingControlStringData]
    @Published var heatingControlData: [HeatingControlData]
    
    func setHeatingControlData(heatingControlData: [HeatingControlData]) {
        self.heatingControlData = heatingControlData
    }
    
    init(serverProfile: ServerProfile?) {
        guard
            let serverProfile = serverProfile
        else {
            heatingControlStringData = [HeatingControlStringData]()
            heatingControlData = [HeatingControlData]()
            print ("HeatingGetControlData: Invalid server profile.")
            return
        }
        
        let subPage = "getHeatingSetVals.php"
        
        self.heatingControlData = [HeatingControlData]()
        self.heatingControlStringData = [HeatingControlStringData]()
        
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
