//
//  OverviewData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.07.23.
//

import Foundation

struct SummaryData: Codable {
    
    let timestamp: String
    let tempWater: String
    let tempWaterFiltered: String
    let pH: String
    let pHFiltered: String
    let conductivity: String
    let conductivityFiltered: String
    let tankLevelSwitch: String
    let surfaceVentilation: String
    let tempAmbient: String
    let humidityAmbient: String
    let heating: String

    init(from decoder: Decoder) throws {
        var container = try decoder.unkeyedContainer()
        timestamp = try container.decode(String.self)
        tempWater = try container.decode(String.self)
        tempWaterFiltered = try container.decode(String.self)
        pH = try container.decode(String.self)
        pHFiltered = try container.decode(String.self)
        conductivity = try container.decode(String.self)
        conductivityFiltered = try container.decode(String.self)
        tankLevelSwitch = try container.decode(String.self)
        surfaceVentilation = try container.decode(String.self)
        tempAmbient = try container.decode(String.self)
        humidityAmbient = try container.decode(String.self)
        heating = try container.decode(String.self)
    }
    
    init() {
        timestamp = "NA"
        tempWater = "NA"
        tempWaterFiltered = "NA"
        pH = "NA"
        pHFiltered = "NA"
        conductivity = "NA"
        conductivityFiltered = "NA"
        tankLevelSwitch = "NA"
        surfaceVentilation = "NA"
        tempAmbient = "NA"
        humidityAmbient = "NA"
        heating = "NA"
    }
    
    init(timestamp: String, tempWater: String, tempWaterFiltered: String, pH: String, pHFiltered: String, conductivity: String, conductivityFiltered: String, tankLevelSwitch: String, surfaceVentilation: String, tempAmbient: String, humidityAmbient: String, heating: String) {
        // initializer used for mock data
        self.timestamp = timestamp
        self.tempWater = tempWater
        self.tempWaterFiltered = tempWaterFiltered
        self.pH = pH
        self.pHFiltered = pHFiltered
        self.conductivity = conductivity
        self.conductivityFiltered = conductivityFiltered
        self.tankLevelSwitch = tankLevelSwitch
        self.surfaceVentilation = surfaceVentilation
        self.tempAmbient = tempAmbient
        self.humidityAmbient = humidityAmbient
        self.heating = heating
    }
}

