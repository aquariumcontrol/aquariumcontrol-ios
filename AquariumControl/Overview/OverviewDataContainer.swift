//
//  OverviewDataContainer.swift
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

/// A container for overview data, supporting encoding and decoding.
struct OverviewDataContainer: Codable {
    /// The raw overview data from SharedAquariumControl.
    var data: SharedAquariumControl.OverviewData

    /// The timestamp of the overview data.
    var timestamp: Date {
        Date(timeIntervalSince1970: Double(data.timestamp) / 1000.0)
    }
    /// The water temperature.
    var tempWater: Double { data.waterTemperature }
    /// The filtered water temperature.
    var tempWaterFiltered: Double { data.filteredWaterTemperature }
    /// The pH value.
    var pH: Double { data.phValue }
    /// The filtered pH value.
    var pHFiltered: Double { data.filteredPhValue }
    /// The conductivity.
    var conductivity: Double { data.conductivity }
    /// The filtered conductivity.
    var conductivityFiltered: Double { data.filteredConductivity }
    /// The tank level switch position.
    var tankLevelSwitch: String { data.tankLevelSwitchPosition }
    /// A flag indicating if the surface ventilation is on.
    var surfaceVentilation: Bool { data.surfaceVentilationStatus == "ON" }
    /// The ambient temperature.
    var tempAmbient: Double { data.ambientTemperature }
    /// The ambient humidity.
    var humidityAmbient: Double { data.ambientHumidity }
    /// A flag indicating if the heating is on.
    var heating: Bool { data.heatingStatus == "ON" }

    // MARK: - Display Helpers
    
    /// A string representation of the heating state.
    var heatingStateString: String {
        return heating ? "ON" : "OFF"
    }
    
    /// A string representation of the ventilation state.
    var ventilationStateString: String {
        return surfaceVentilation ? "ON" : "OFF"
    }
    
    /// The coding keys for `OverviewDataContainer`.
    enum CodingKeys: String, CodingKey {
        /// The timestamp key.
        case timestamp = "timestamp"
        /// The water temperature key.
        case tempWater = "waterTemperature"
        /// The filtered water temperature key.
        case tempWaterFiltered = "filteredWaterTemperature"
        /// The pH value key.
        case pH = "phValue"
        /// The filtered pH value key.
        case pHFiltered = "filteredPhValue"
        /// The conductivity key.
        case conductivity = "conductivity"
        /// The filtered conductivity key.
        case conductivityFiltered = "filteredConductivity"
        /// The tank level switch position key.
        case tankLevelSwitch = "tankLevelSwitchPosition"
        /// The surface ventilation status key.
        case surfaceVentilation = "surfaceVentilationStatus"
        /// The ambient temperature key.
        case tempAmbient = "ambientTemperature"
        /// The ambient humidity key.
        case humidityAmbient = "ambientHumidity"
        /// The heating status key.
        case heating = "heatingStatus"
    }

    /// Initializes the overview data container from a decoder.
    ///
    /// - Parameter decoder: The decoder to use for decoding.
    /// - Throws: An error if decoding fails.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        /// Decodes a double value for a given key.
        ///
        /// - Parameter key: The coding key to decode.
        /// - Returns: The decoded double value, or 0.0 if decoding fails.
        func decodeDouble(_ key: CodingKeys) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        /// Decodes a string value for a given key.
        ///
        /// - Parameter key: The coding key to decode.
        /// - Returns: The decoded string value, or "NA" if decoding fails.
        func decodeString(_ key: CodingKeys) -> String {
            if let str = try? container.decode(String.self, forKey: key) { return str }
            if let intVal = try? container.decode(Int.self, forKey: key) { return String(intVal) }
            return "NA"
        }
        
        let timestampStr = (try? container.decode(String.self, forKey: .timestamp)) ?? ""
        let timestamp = Int64((DateFormatter.defaultDisplayFormatter.date(from: timestampStr) ?? Date()).timeIntervalSince1970 * 1000)
        
        self.data = SharedAquariumControl.OverviewData(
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
    
    /// Initializes the overview data container with default or mock values.
    ///
    /// - Parameters:
    ///   - timestamp: The timestamp of the overview data.
    ///   - tempWater: The water temperature.
    ///   - tempWaterFiltered: The filtered water temperature.
    ///   - pH: The pH value.
    ///   - pHFiltered: The filtered pH value.
    ///   - conductivity: The conductivity.
    ///   - conductivityFiltered: The filtered conductivity.
    ///   - tankLevelSwitch: The tank level switch position.
    ///   - surfaceVentilation: A flag indicating if the surface ventilation is on.
    ///   - tempAmbient: The ambient temperature.
    ///   - humidityAmbient: The ambient humidity.
    ///   - heating: A flag indicating if the heating is on.
    init(timestamp: Date = Date(), tempWater: Double = 0, tempWaterFiltered: Double = 0, pH: Double = 0, pHFiltered: Double = 0, conductivity: Double = 0, conductivityFiltered: Double = 0, tankLevelSwitch: String = "NA", surfaceVentilation: Bool = false, tempAmbient: Double = 0, humidityAmbient: Double = 0, heating: Bool = false) {
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        self.data = SharedAquariumControl.OverviewData(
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

    /// Encodes the overview data container to an encoder.
    ///
    /// - Parameter encoder: The encoder to use for encoding.
    /// - Throws: An error if encoding fails.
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
