//
//  SummaryData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.07.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import Foundation

struct SummaryData: Codable {
    
    let timestamp: Date
    let tempWater: Double
    let tempWaterFiltered: Double
    let pH: Double
    let pHFiltered: Double
    let conductivity: Double
    let conductivityFiltered: Double
    let tankLevelSwitch: String
    let surfaceVentilation: Bool
    let tempAmbient: Double
    let humidityAmbient: Double
    let heating: Bool

    // MARK: - Display Helpers
    
    var heatingStateString: String {
        return heating ? "ON" : "OFF"
    }
    
    var ventilationStateString: String {
        return surfaceVentilation ? "ON" : "OFF"
    }
    
    enum CodingKeys: String, CodingKey {
        case timestamp = "timestamp"
        case tempWater = "waterTemperature"
        case tempWaterFiltered = "filteredWaterTemperature"
        case pH = "phValue"
        case pHFiltered = "filteredPhValue"
        case conductivity = "conductivity"
        case conductivityFiltered = "filteredConductivity"
        case tankLevelSwitch = "tankLevelSwitchPosition"
        case surfaceVentilation = "surfaceVentilationStatus"
        case tempAmbient = "ambientTemperature"
        case humidityAmbient = "ambientHumidity"
        case heating = "heatingStatus"
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Helper to safely decode Double/String -> Double
        func decodeDouble(_ key: CodingKeys) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        // Helper to safely decode Bool/String/Int -> Bool
        func decodeBool(_ key: CodingKeys) -> Bool {
            if let val = try? container.decode(Bool.self, forKey: key) { return val }
            if let intVal = try? container.decode(Int.self, forKey: key) { return intVal != 0 }
            if let strVal = try? container.decode(String.self, forKey: key) {
                return (strVal == "1" || strVal.lowercased() == "true" || strVal == "ON")
            }
            return false
        }
        
        self.timestamp = {
            let str = try? container.decode(String.self, forKey: .timestamp)
            return DateFormatter.defaultDisplayFormatter.date(from: str ?? "") ?? Date()
        }()
        
        self.tempWater = decodeDouble(.tempWater)
        self.tempWaterFiltered = decodeDouble(.tempWaterFiltered)
        self.pH = decodeDouble(.pH)
        self.pHFiltered = decodeDouble(.pHFiltered)
        self.conductivity = decodeDouble(.conductivity)
        self.conductivityFiltered = decodeDouble(.conductivityFiltered)
        self.tankLevelSwitch = (try? container.decode(String.self, forKey: .tankLevelSwitch)) ?? "NA"
        self.surfaceVentilation = decodeBool(.surfaceVentilation)
        self.tempAmbient = decodeDouble(.tempAmbient)
        self.humidityAmbient = decodeDouble(.humidityAmbient)
        self.heating = decodeBool(.heating)
    }
    
    // Default / Mock Init
    init(timestamp: Date = Date(), tempWater: Double = 0, tempWaterFiltered: Double = 0, pH: Double = 0, pHFiltered: Double = 0, conductivity: Double = 0, conductivityFiltered: Double = 0, tankLevelSwitch: String = "NA", surfaceVentilation: Bool = false, tempAmbient: Double = 0, humidityAmbient: Double = 0, heating: Bool = false) {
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
