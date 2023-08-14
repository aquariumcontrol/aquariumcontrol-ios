//
//  DisplayDataSample.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.08.23.
//

import Foundation

class DisplayDataStringSample: Codable {
    let Timestamp: String
    let Temperature: String
    let TemperatureFiltered: String
//    let temperatureFiltered: Double
    let pH: String
    //let pHValue: Double
    let pHFiltered: String
    //let pHFilteredValue: Double
    let Conductivity: String
    //let conductivity: Double
    let ConductivityFiltered: String
    //let conductivityFiltered: Double
    let ConductivityCompensated: String
    //let conductivityFilteredCompensated: Double
    let RefillTankLevel: String
    //let refillTankLevel: Double
    let RefillTankLevelFiltered: String
    //let refillTankLevelFiltered: Double
    let RefillInProgress: String
    //let refillInProgress: Int
    let MainTankLevelSwitchStatus: String
    //let mainTankLevelSwitchStatus: Int
    let SurfaceVentilation: String
    //let surfaceVentilation: Int
    let AmbTemp: String
    //let temperatureAmbient: Double
    let AmbHum: String
    //let humidityAmbient: Double
    let Heater: String
    //let heater: Int
       
    init(Timestamp: String, Temperature: String, TemperatureFiltered: String, pH: String, pHFiltered: String, Conductivity: String, ConductivityFiltered: String, ConductivityCompensated: String, RefillTankLevel: String, RefillTankLevelFiltered: String, RefillInProgress: String, MainTankLevelSwitchStatus: String, SurfaceVentilation: String, AmbTemp: String, AmbHum: String, Heater: String) {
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
