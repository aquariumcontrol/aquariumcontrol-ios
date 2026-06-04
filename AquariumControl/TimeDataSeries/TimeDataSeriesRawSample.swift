//
//  TimeDataSeriesRawSample.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.08.23.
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

/// Represents a single row of raw data from the API
struct TimeDataSeriesRawSample: Codable {
    /// The `sample` property.
    var sample: TimeDataSample
    
    /// The `timestamp` property.
    var timestamp: Date { Date(timeIntervalSince1970: Double(sample.timestamp) / 1000.0) }
    /// The `temperature` property.
    var temperature: Double { sample.temperature }
    /// The `temperatureFiltered` property.
    var temperatureFiltered: Double { sample.temperatureFiltered }
    /// The `pH` property.
    var pH: Double { sample.pH }
    /// The `pHFiltered` property.
    var pHFiltered: Double { sample.pHFiltered }
    /// The `conductivity` property.
    var conductivity: Double { sample.conductivity }
    /// The `conductivityFiltered` property.
    var conductivityFiltered: Double { sample.conductivityFiltered }
    /// The `refillInProgress` property.
    var refillInProgress: Int { Int(sample.refillInProgress) }
    /// The `tankLevelSwitchPosition` property.
    var tankLevelSwitchPosition: Int { Int(sample.mainTankLevelSwitchStatus) }
    /// The `surfaceVentilation` property.
    var surfaceVentilation: Int { Int(sample.surfaceVentilation) }
    /// The `temperatureAmbient` property.
    var temperatureAmbient: Double { sample.ambientTemperature }
    /// The `humidityAmbient` property.
    var humidityAmbient: Double { sample.ambientHumidity }
    /// The `heater` property.
    var heater: Int { Int(sample.heater) }
    
    // Additional fields not in KMP yet
    
    // Map PascalCase JSON keys to camelCase Swift properties
    /// The `CodingKeys` enum.
    enum CodingKeys: String, CodingKey {
        case timestamp = "timestamp"
        case temperature = "waterTemperature"
        case temperatureFiltered = "waterTemperatureFiltered"
        case pH = "phValue"
        case pHFiltered = "phValueFiltered"
        case conductivity = "conductivity"
        case conductivityFiltered = "conductivityFiltered"
        case refillInProgress = "refillInProgress"
        case tankLevelSwitchPosition = "tankLevelSwitchPosition"
        case surfaceVentilation = "surfaceVentilationStatus"
        case temperatureAmbient = "ambientTemperature"
        case humidityAmbient = "ambientHumidity"
        case heater = "heaterStatus"
    }
    
    // For creation of mock data
    /// Initializes a new instance of the type.
    /// - Parameter timestamp: The timestamp parameter.
    /// - Parameter temperature: The temperature parameter.
    /// - Parameter temperatureFiltered: The temperatureFiltered parameter.
    /// - Parameter pH: The pH parameter.
    /// - Parameter pHFiltered: The pHFiltered parameter.
    /// - Parameter conductivity: The conductivity parameter.
    /// - Parameter conductivityFiltered: The conductivityFiltered parameter.
    /// - Parameter refillInProgress: The refillInProgress parameter.
    /// - Parameter tankLevelSwitchPosition: The tankLevelSwitchPosition parameter.
    /// - Parameter surfaceVentilation: The surfaceVentilation parameter.
    /// - Parameter temperatureAmbient: The temperatureAmbient parameter.
    /// - Parameter humidityAmbient: The humidityAmbient parameter.
    /// - Parameter heater: The heater parameter.
    init(timestamp: Date, temperature: Double, temperatureFiltered: Double, pH: Double,
         pHFiltered: Double, conductivity: Double, conductivityFiltered: Double,
         refillInProgress: Int,
         tankLevelSwitchPosition: Int,
         surfaceVentilation: Int, temperatureAmbient: Double,
         humidityAmbient: Double, heater: Int) {
        self.sample = TimeDataSample(
            timestamp: Int64(timestamp.timeIntervalSince1970 * 1000),
            temperature: temperature,
            temperatureFiltered: temperatureFiltered,
            pH: pH,
            pHFiltered: pHFiltered,
            conductivity: conductivity,
            conductivityFiltered: conductivityFiltered,
            refillInProgress: Int32(refillInProgress),
            mainTankLevelSwitchStatus: Int32(tankLevelSwitchPosition),
            surfaceVentilation: Int32(surfaceVentilation),
            ambientTemperature: temperatureAmbient,
            ambientHumidity: humidityAmbient,
            heater: Int32(heater)
        )
    }
    
    /// Initializes a new instance of the type.
    init(from decoder: Decoder) throws {
        /// The `container` property.
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        /// The `decodeDouble` function.
        /// - Parameter key: The key parameter.
        /// - Returns: The return value.
        func decodeDouble(_ key: CodingKeys) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        /// The `decodeInt` function.
        /// - Parameter key: The key parameter.
        /// - Returns: The return value.
        func decodeInt(_ key: CodingKeys) -> Int {
            if let val = try? container.decode(Int.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Int(str) ?? 0 }
            return 0
        }

        /// The `dateStr` property.
        let dateStr = (try? container.decode(String.self, forKey: .timestamp)) ?? ""
        /// The `date` property.
        let date = DateFormatter.defaultDisplayFormatter.date(from: dateStr) ?? Date()
        
        self.sample = TimeDataSample(
            timestamp: Int64(date.timeIntervalSince1970 * 1000),
            temperature: decodeDouble(.temperature),
            temperatureFiltered: decodeDouble(.temperatureFiltered),
            pH: decodeDouble(.pH),
            pHFiltered: decodeDouble(.pHFiltered),
            conductivity: decodeDouble(.conductivity),
            conductivityFiltered: decodeDouble(.conductivityFiltered),
            refillInProgress: Int32(decodeInt(.refillInProgress)),
            mainTankLevelSwitchStatus: Int32(decodeInt(.tankLevelSwitchPosition)),
            surfaceVentilation: Int32(decodeInt(.surfaceVentilation)),
            ambientTemperature: decodeDouble(.temperatureAmbient),
            ambientHumidity: decodeDouble(.humidityAmbient),
            heater: Int32(decodeInt(.heater))
        )
    }

    /// The `encode` function.
    func encode(to encoder: Encoder) throws {
        /// The `container` property.
        var container = encoder.container(keyedBy: CodingKeys.self)
        /// The `dateString` property.
        let dateString = DateFormatter.defaultDisplayFormatter.string(from: timestamp)
        try container.encode(dateString, forKey: .timestamp)
        try container.encode(sample.temperature, forKey: .temperature)
        try container.encode(sample.temperatureFiltered, forKey: .temperatureFiltered)
        try container.encode(sample.pH, forKey: .pH)
        try container.encode(sample.pHFiltered, forKey: .pHFiltered)
        try container.encode(sample.conductivity, forKey: .conductivity)
        try container.encode(sample.conductivityFiltered, forKey: .conductivityFiltered)
        try container.encode(Int(sample.refillInProgress), forKey: .refillInProgress)
        try container.encode(Int(sample.mainTankLevelSwitchStatus), forKey: .tankLevelSwitchPosition)
        try container.encode(Int(sample.surfaceVentilation), forKey: .surfaceVentilation)
        try container.encode(sample.ambientTemperature, forKey: .temperatureAmbient)
        try container.encode(sample.ambientHumidity, forKey: .humidityAmbient)
        try container.encode(Int(sample.heater), forKey: .heater)
    }
}
