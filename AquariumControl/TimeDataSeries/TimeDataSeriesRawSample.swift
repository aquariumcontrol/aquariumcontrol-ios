//
//  TimeDataSeriesRawSample.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.08.23.
//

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
    let conductivityFilteredCompensated: Double
    let refillInProgress: Int
    let mainTankLevel: Int
    let surfaceVentilation: Int
    let temperatureAmbient: Double
    let humidityAmbient: Double
    let heater: Int
    
    // Map PascalCase JSON keys to camelCase Swift properties
    enum CodingKeys: String, CodingKey {
        case timestamp = "Timestamp"
        case temperature = "Temperature"
        case temperatureFiltered = "TemperatureFiltered"
        case pH = "pH"
        case pHFiltered = "pHFiltered"
        case conductivity = "Conductivity"
        case conductivityFiltered = "ConductivityFiltered"
        case conductivityFilteredCompensated = "ConductivityCompensated"
        case refillInProgress = "RefillInProgress"
        case mainTankLevel = "MainTankLevelSwitchStatus" // Check API key mapping
        case surfaceVentilation = "SurfaceVentilation"
        case temperatureAmbient = "AmbTemp"
        case humidityAmbient = "AmbHum"
        case heater = "Heater"
        // Note: RefillTankLevel keys were in StringSample but seemingly unused in final logic?
    }
    
    // For creation of mock data
    init(timestamp: Date, temperature: Double, temperatureFiltered: Double, pH: Double,
         pHFiltered: Double, conductivity: Double, conductivityFiltered: Double,
         conductivityFilteredCompensated: Double, refillInProgress: Int,
         mainTankLevel: Int, surfaceVentilation: Int, temperatureAmbient: Double,
         humidityAmbient: Double, heater: Int) {
        self.timestamp = timestamp
        self.temperature = temperature
        self.temperatureFiltered = temperatureFiltered
        self.pH = pH
        self.pHFiltered = pHFiltered
        self.conductivity = conductivity
        self.conductivityFiltered = conductivityFiltered
        self.conductivityFilteredCompensated = conductivityFilteredCompensated
        self.refillInProgress = refillInProgress
        self.mainTankLevel = mainTankLevel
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
        if let date = DateFormatter.sqlDateFormatter.date(from: dateStr) {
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
        self.conductivityFilteredCompensated = decodeDouble(.conductivityFilteredCompensated)
        self.temperatureAmbient = decodeDouble(.temperatureAmbient)
        self.humidityAmbient = decodeDouble(.humidityAmbient)
        
        self.refillInProgress = decodeInt(.refillInProgress)
        self.mainTankLevel = decodeInt(.mainTankLevel)
        self.surfaceVentilation = decodeInt(.surfaceVentilation)
        self.heater = decodeInt(.heater)
    }
}

// Ensure DateFormatter extension exists
extension DateFormatter {
    static let sqlDateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd HH:mm:ss"
        df.locale = Locale(identifier: "en_US_POSIX")
        return df
    }()
}
