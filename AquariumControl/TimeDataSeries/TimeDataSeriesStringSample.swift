//
//  DisplayDataSample.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.08.23.
//

import Foundation

struct TimeDataSeriesStringSample: Codable {
    let Timestamp: String
    let Temperature: String
    let TemperatureFiltered: String
    let pH: String
    let pHFiltered: String
    let Conductivity: String
    let ConductivityFiltered: String
    let ConductivityCompensated: String
    let RefillTankLevel: String
    let RefillTankLevelFiltered: String
    let RefillInProgress: String
    let MainTankLevelSwitchStatus: String
    let SurfaceVentilation: String
    let AmbTemp: String
    let AmbHum: String
    let Heater: String
       
    init(Timestamp: String,
         Temperature: String,
         TemperatureFiltered: String,
         pH: String,
         pHFiltered: String,
         Conductivity: String,
         ConductivityFiltered: String,
         ConductivityCompensated: String,
         RefillTankLevel: String,
         RefillTankLevelFiltered: String,
         RefillInProgress: String,
         MainTankLevelSwitchStatus: String,
         SurfaceVentilation: String,
         AmbTemp: String,
         AmbHum: String,
         Heater: String) {
        self.Timestamp = Timestamp
        self.Temperature = Temperature
        self.TemperatureFiltered = TemperatureFiltered
        self.pH = pH
        self.pHFiltered = pHFiltered
        self.Conductivity = Conductivity
        self.ConductivityFiltered = ConductivityFiltered
        self.ConductivityCompensated = ConductivityCompensated
        self.RefillTankLevel = RefillTankLevel
        self.RefillTankLevelFiltered = RefillTankLevelFiltered
        self.RefillInProgress = RefillInProgress
        self.MainTankLevelSwitchStatus = MainTankLevelSwitchStatus
        self.SurfaceVentilation = SurfaceVentilation
        self.AmbTemp = AmbTemp
        self.AmbHum = AmbHum
        self.Heater = Heater
    }    
}
