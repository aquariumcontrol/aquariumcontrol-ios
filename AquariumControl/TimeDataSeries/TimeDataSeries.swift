//
//  TimeDataSeries.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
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

// MARK: - Point Structures
/// The `TemperatureDataPoint` struct.
struct TemperatureDataPoint: Identifiable {
    /// The `id` property.
    let id = UUID()
    /// The `date` property.
    var date: Date
    /// The `temperature` property.
    var temperature: Double
}

/// The `HumidityDataPoint` struct.
struct HumidityDataPoint: Identifiable {
    /// The `id` property.
    let id = UUID()
    /// The `date` property.
    var date: Date
    /// The `humidity` property.
    var humidity: Double
}

/// The `pHDataPoint` struct.
struct pHDataPoint: Identifiable {
    /// The `id` property.
    let id = UUID()
    /// The `date` property.
    var date: Date
    /// The `pH` property.
    var pH: Double
}

/// The `ConductivityDataPoint` struct.
struct ConductivityDataPoint: Identifiable {
    /// The `id` property.
    let id = UUID()
    /// The `date` property.
    var date: Date
    /// The `conductivity` property.
    var conductivity: Double
}

/// The `OnOffDataPoint` struct.
struct OnOffDataPoint: Identifiable {
    /// The `id` property.
    let id = UUID()
    /// The `date` property.
    var date: Date
    /// The `isOn` property.
    var isOn: Int
}

// MARK: - Main Container
/// The `TimeDataSeries` struct.
struct TimeDataSeries {
    
    // Arrays for Charts
    /// The `humidityDataSeries` property.
    var humidityDataSeries: [HumidityDataPoint] = []
    /// The `ambientTemperatureDataSeries` property.
    var ambientTemperatureDataSeries: [TemperatureDataPoint] = []
    /// The `temperatureDataSeries` property.
    var temperatureDataSeries: [TemperatureDataPoint] = []
    /// The `temperatureFilteredDataSeries` property.
    var temperatureFilteredDataSeries: [TemperatureDataPoint] = []
    /// The `surfaceVentilationDataSeries` property.
    var surfaceVentilationDataSeries: [OnOffDataPoint] = []
    /// The `refillInProgressDataSeries` property.
    var refillInProgressDataSeries: [OnOffDataPoint] = []
    /// The `pHDataSeries` property.
    var pHDataSeries: [pHDataPoint] = []
    /// The `pHFilteredDataSeries` property.
    var pHFilteredDataSeries: [pHDataPoint] = []
    /// The `conductivityDataSeries` property.
    var conductivityDataSeries: [ConductivityDataPoint] = []
    /// The `conductivityFilteredDataSeries` property.
    var conductivityFilteredDataSeries: [ConductivityDataPoint] = []
    /// The `mainTankLevelSwitchPositionDataSeries` property.
    var mainTankLevelSwitchPositionDataSeries: [OnOffDataPoint] = []
    /// The `heaterDataSeries` property.
    var heaterDataSeries: [OnOffDataPoint] = []

    // Constants for Chart Labels
    /// The `humidityDataSeriesName` property.
    let humidityDataSeriesName = "Humidity"
    /// The `humidityDataSeriesXUnit` property.
    let humidityDataSeriesXUnit = "Date"
    /// The `humidityDataSeriesYUnit` property.
    let humidityDataSeriesYUnit = "%"
    
    /// The `ambientTemperatureDataSeriesName` property.
    let ambientTemperatureDataSeriesName = "Ambient temperature"
    /// The `temperatureDataSeriesName` property.
    let temperatureDataSeriesName = "Temperature"
    
    /// The `temperatureFilteredDataSeriesName` property.
    let temperatureFilteredDataSeriesName = "Temperature filtered"
    /// The `temperatureDataSeriesXUnit` property.
    let temperatureDataSeriesXUnit = "Date"
    /// The `temperatureDataSeriesYUnit` property.
    let temperatureDataSeriesYUnit = "°C"
    
    /// The `surfaceVentilationDataSeriesName` property.
    let surfaceVentilationDataSeriesName = "Surface ventilation"
    /// The `surfaceVentilationDataSeriesXUnit` property.
    let surfaceVentilationDataSeriesXUnit = "Date"
    /// The `surfaceVentilationDataSeriesYUnit` property.
    let surfaceVentilationDataSeriesYUnit = "ON/OFF"
    
    /// The `mainTankLevelSwitchPositionDataSeriesName` property.
    let mainTankLevelSwitchPositionDataSeriesName = "Main tank level"
    /// The `mainTankLevelSwitchPositionDataSeriesXUnit` property.
    let mainTankLevelSwitchPositionDataSeriesXUnit = "Date"
    /// The `mainTankLevelSwitchPositionDataSeriesYUnit` property.
    let mainTankLevelSwitchPositionDataSeriesYUnit = "ON/OFF"
    
    /// The `pHDataSeriesName` property.
    let pHDataSeriesName = "pH"
    /// The `pHDataSeriesXUnit` property.
    let pHDataSeriesXUnit = "Date"
    /// The `pHDataSeriesYUnit` property.
    let pHDataSeriesYUnit = "-"
    
    /// The `conductivityDataSeriesName` property.
    let conductivityDataSeriesName = "Conductivity"
    /// The `conductivityFilteredDataSeriesName` property.
    let conductivityFilteredDataSeriesName = "Conductivity filtered"
    /// The `conductivityDataSeriesXUnit` property.
    let conductivityDataSeriesXUnit = "Date"
    /// The `conductivityDataSeriesYUnit` property.
    let conductivityDataSeriesYUnit = "µS/cm"

    /// The `heaterDataSeriesName` property.
    let heaterDataSeriesName = "Heater"
    /// The `heaterDataSeriesXUnit` property.
    let heaterDataSeriesXUnit = "Date"
    /// The `heaterDataSeriesYUnit` property.
    let heaterDataSeriesYUnit = "ON/OFF"

    /// The `refillInProgressDataSeriesName` property.
    let refillInProgressDataSeriesName = "Refill in progress"
    /// The `refillInProgressDataSeriesXUnit` property.
    let refillInProgressDataSeriesXUnit = "Date"
    /// The `refillInProgressDataSeriesYUnit` property.
    let refillInProgressDataSeriesYUnit = "ON/OFF"
    
    /// The `pHFilteredDataSeriesXUnit` property.
    let pHFilteredDataSeriesXUnit = "Date"
    /// The `pHFilteredDataSeriesYUnit` property.
    let pHFilteredDataSeriesYUnit = "-"
    /// The `pHFilteredDataSeriesName` property.
    let pHFilteredDataSeriesName = "pHFiltered"
    
    // Y-Scales (Min, Max)
    /// The `humidityYScale` property.
    var humidityYScale: [Double] = [0.0, 100.0]
    /// The `temperatureYScale` property.
    var temperatureYScale: [Double] = [20.0, 30.0]
    /// The `pHYScale` property.
    var pHYScale: [Double] = [6.0, 8.0]
    /// The `conductivityYScale` property.
    var conductivityYScale: [Double] = [40000.0, 60000.0]
    
    // MARK: - Init from Raw Data
    /// Initializes a new instance of the type.
    /// - Parameter rawSamples: The rawSamples parameter.
    init(rawSamples: [TimeDataSeriesRawSample] = []) {
        guard !rawSamples.isEmpty else { return }
        
        // 1. Map Raw Data to Specific Arrays
        for sample in rawSamples {
            humidityDataSeries.append(HumidityDataPoint(date: sample.timestamp, humidity: sample.humidityAmbient))
            
            ambientTemperatureDataSeries.append(TemperatureDataPoint(date: sample.timestamp, temperature: sample.temperatureAmbient))
            temperatureDataSeries.append(TemperatureDataPoint(date: sample.timestamp, temperature: sample.temperature))
            temperatureFilteredDataSeries.append(TemperatureDataPoint(date: sample.timestamp, temperature: sample.temperatureFiltered))
            
            pHDataSeries.append(pHDataPoint(date: sample.timestamp, pH: sample.pH))
            pHFilteredDataSeries.append(pHDataPoint(date: sample.timestamp, pH: sample.pHFiltered))
            
            conductivityDataSeries.append(ConductivityDataPoint(date: sample.timestamp, conductivity: sample.conductivity))
            conductivityFilteredDataSeries.append(ConductivityDataPoint(date: sample.timestamp, conductivity: sample.conductivityFiltered))
            
            surfaceVentilationDataSeries.append(OnOffDataPoint(date: sample.timestamp, isOn: sample.surfaceVentilation))
            refillInProgressDataSeries.append(OnOffDataPoint(date: sample.timestamp, isOn: sample.refillInProgress))
            mainTankLevelSwitchPositionDataSeries.append(OnOffDataPoint(date: sample.timestamp, isOn: sample.tankLevelSwitchPosition))
            heaterDataSeries.append(OnOffDataPoint(date: sample.timestamp, isOn: sample.heater))
        }
        
        // 2. Calculate Scales (Min/Max Logic)
        calculateScales()
    }
    
    private mutating func calculateScales() {
        // Temperature Scale
        /// The `allTemps` property.
        let allTemps = (temperatureDataSeries + temperatureFilteredDataSeries + ambientTemperatureDataSeries).map { $0.temperature }
        if let minT = allTemps.min(), let maxT = allTemps.max() {
            temperatureYScale = [floor(minT - 1), ceil(maxT + 1)]
        }
        
        // pH Scale
        /// The `allPH` property.
        let allPH = (pHDataSeries + pHFilteredDataSeries).map { $0.pH }
        if let minP = allPH.min(), let maxP = allPH.max() {
            pHYScale = [floor(minP - 0.2), ceil(maxP + 0.2)]
        }
        
        // Conductivity Scale
        /// The `allCond` property.
        let allCond = (conductivityDataSeries + conductivityFilteredDataSeries).map { $0.conductivity }
        if let minC = allCond.min(), let maxC = allCond.max() {
            conductivityYScale = [floor(minC - 500), ceil(maxC + 500)]
        }
        
        // Humidity Scale
        /// The `allHum` property.
        let allHum = humidityDataSeries.map { $0.humidity }
        if let minH = allHum.min(), let maxH = allHum.max() {
            humidityYScale = [max(0, floor(minH - 5)), min(100, ceil(maxH + 5))]
        }
    }
}
