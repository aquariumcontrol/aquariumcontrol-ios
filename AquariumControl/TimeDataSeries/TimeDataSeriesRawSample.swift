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

/// Represents a single row of raw data from the API
struct TimeDataSeriesRawSample: Codable {
    let timestamp: Date
    let temperature: Double
    let temperatureFiltered: Double
    let pH: Double
    let pHFiltered: Double
    let conductivity: Double
    let conductivityFiltered: Double
    let refillInProgress: Int
    let tankLevelSwitchPosition: Int
    let tankLevelSwitchInvalid: Int
    let tankLevelSwitchPositionStabilized: Int
    let surfaceVentilation: Int
    let temperatureAmbient: Double
    let humidityAmbient: Double
    let heater: Int
    
    // Map PascalCase JSON keys to camelCase Swift properties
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
        case tankLevelSwitchInvalid = "tankLevelSwitchInvalid"
        case tankLevelSwitchPositionStabilized = "tankLevelSwitchPositionStabilized"
        case surfaceVentilation = "surfaceVentilationStatus"
        case temperatureAmbient = "ambientTemperature"
        case humidityAmbient = "ambientHumidity"
        case heater = "heaterStatus"
    }
    
    // For creation of mock data
    init(timestamp: Date, temperature: Double, temperatureFiltered: Double, pH: Double,
         pHFiltered: Double, conductivity: Double, conductivityFiltered: Double,
         refillInProgress: Int,
         tankLevelSwitchPosition: Int, tankLevelSwitchInvalid: Int, tankLevelSwitchPositionStabilized: Int,
         surfaceVentilation: Int, temperatureAmbient: Double,
         humidityAmbient: Double, heater: Int) {
        self.timestamp = timestamp
        self.temperature = temperature
        self.temperatureFiltered = temperatureFiltered
        self.pH = pH
        self.pHFiltered = pHFiltered
        self.conductivity = conductivity
        self.conductivityFiltered = conductivityFiltered
        self.refillInProgress = refillInProgress
        self.tankLevelSwitchPosition = tankLevelSwitchPosition
        self.tankLevelSwitchInvalid = tankLevelSwitchInvalid
        self.tankLevelSwitchPositionStabilized = tankLevelSwitchPositionStabilized
        self.surfaceVentilation = surfaceVentilation
        self.temperatureAmbient = temperatureAmbient
        self.humidityAmbient = humidityAmbient
        self.heater = heater
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Helper to safely decode String/Double/Int
        func decodeDouble(_ key: CodingKeys) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        func decodeInt(_ key: CodingKeys) -> Int {
            if let val = try? container.decode(Int.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Int(str) ?? 0 }
            return 0
        }

        // Decode Date
        let dateStr = try container.decode(String.self, forKey: .timestamp)
        if let date = DateFormatter.defaultDisplayFormatter.date(from: dateStr) {
            self.timestamp = date
        } else {
            self.timestamp = Date()
        }
        
        self.temperature = decodeDouble(.temperature)
        self.temperatureFiltered = decodeDouble(.temperatureFiltered)
        self.pH = decodeDouble(.pH)
        self.pHFiltered = decodeDouble(.pHFiltered)
        self.conductivity = decodeDouble(.conductivity)
        self.conductivityFiltered = decodeDouble(.conductivityFiltered)
        self.temperatureAmbient = decodeDouble(.temperatureAmbient)
        self.humidityAmbient = decodeDouble(.humidityAmbient)
        self.refillInProgress = decodeInt(.refillInProgress)
        self.tankLevelSwitchPosition = decodeInt(.tankLevelSwitchPosition)
        self.tankLevelSwitchInvalid = decodeInt(.tankLevelSwitchInvalid)
        self.tankLevelSwitchPositionStabilized = decodeInt(.tankLevelSwitchPositionStabilized)
        self.surfaceVentilation = decodeInt(.surfaceVentilation)
        self.heater = decodeInt(.heater)
    }
}
