//
//  SummaryDataContainer.swift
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
import SharedAquariumControl

struct SummaryDataContainer: Codable {
    var data: SharedAquariumControl.SummaryData

    var timestamp: Date {
        Date(timeIntervalSince1970: Double(data.timestamp) / 1000.0)
    }
    var tempWater: Double { data.waterTemperature }
    var tempWaterFiltered: Double { data.filteredWaterTemperature }
    var pH: Double { data.phValue }
    var pHFiltered: Double { data.filteredPhValue }
    var conductivity: Double { data.conductivity }
    var conductivityFiltered: Double { data.filteredConductivity }
    var tankLevelSwitch: String { data.tankLevelSwitchPosition }
    var surfaceVentilation: Bool { data.surfaceVentilationStatus == "ON" }
    var tempAmbient: Double { data.ambientTemperature }
    var humidityAmbient: Double { data.ambientHumidity }
    var heating: Bool { data.heatingStatus == "ON" }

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
        
        func decodeDouble(_ key: CodingKeys) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        func decodeString(_ key: CodingKeys) -> String {
            if let str = try? container.decode(String.self, forKey: key) { return str }
            if let intVal = try? container.decode(Int.self, forKey: key) { return String(intVal) }
            return "NA"
        }
        
        let timestampStr = (try? container.decode(String.self, forKey: .timestamp)) ?? ""
        let timestamp = Int64((DateFormatter.defaultDisplayFormatter.date(from: timestampStr) ?? Date()).timeIntervalSince1970 * 1000)
        
        self.data = SharedAquariumControl.SummaryData(
            timestamp: timestamp,
            waterTemperature: decodeDouble(.tempWater),
            filteredWaterTemperature: decodeDouble(.tempWaterFiltered),
            phValue: decodeDouble(.pH),
            filteredPhValue: decodeDouble(.pHFiltered),
            conductivity: decodeDouble(.conductivity),
            filteredConductivity: decodeDouble(.conductivityFiltered),
            tankLevelSwitchPosition: decodeString(.tankLevelSwitch),
            surfaceVentilationStatus: decodeString(.surfaceVentilation),
            ambientTemperature: decodeDouble(.tempAmbient),
            ambientHumidity: decodeDouble(.humidityAmbient),
            heatingStatus: decodeString(.heating)
        )
    }
    
    // Default / Mock Init
    init(timestamp: Date = Date(), tempWater: Double = 0, tempWaterFiltered: Double = 0, pH: Double = 0, pHFiltered: Double = 0, conductivity: Double = 0, conductivityFiltered: Double = 0, tankLevelSwitch: String = "NA", surfaceVentilation: Bool = false, tempAmbient: Double = 0, humidityAmbient: Double = 0, heating: Bool = false) {
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        self.data = SharedAquariumControl.SummaryData(
            timestamp: timestampMs,
            waterTemperature: tempWater,
            filteredWaterTemperature: tempWaterFiltered,
            phValue: pH,
            filteredPhValue: pHFiltered,
            conductivity: conductivity,
            filteredConductivity: conductivityFiltered,
            tankLevelSwitchPosition: tankLevelSwitch,
            surfaceVentilationStatus: surfaceVentilation ? "ON" : "OFF",
            ambientTemperature: tempAmbient,
            ambientHumidity: humidityAmbient,
            heatingStatus: heating ? "ON" : "OFF"
        )
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(DateFormatter.defaultDisplayFormatter.string(from: timestamp), forKey: .timestamp)
        try container.encode(data.waterTemperature, forKey: .tempWater)
        try container.encode(data.filteredWaterTemperature, forKey: .tempWaterFiltered)
        try container.encode(data.phValue, forKey: .pH)
        try container.encode(data.filteredPhValue, forKey: .pHFiltered)
        try container.encode(data.conductivity, forKey: .conductivity)
        try container.encode(data.filteredConductivity, forKey: .conductivityFiltered)
        try container.encode(data.tankLevelSwitchPosition, forKey: .tankLevelSwitch)
        try container.encode(data.surfaceVentilationStatus, forKey: .surfaceVentilation)
        try container.encode(data.ambientTemperature, forKey: .tempAmbient)
        try container.encode(data.ambientHumidity, forKey: .humidityAmbient)
        try container.encode(data.heatingStatus, forKey: .heating)
    }
}
