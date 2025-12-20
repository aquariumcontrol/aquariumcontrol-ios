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
struct TemperatureDataPoint: Identifiable {
    let id = UUID()
    var date: Date
    var temperature: Double
}

struct HumidityDataPoint: Identifiable {
    let id = UUID()
    var date: Date
    var humidity: Double
}

struct pHDataPoint: Identifiable {
    let id = UUID()
    var date: Date
    var pH: Double
}

struct ConductivityDataPoint: Identifiable {
    let id = UUID()
    var date: Date
    var conductivity: Double
}

struct OnOffDataPoint: Identifiable {
    let id = UUID()
    var date: Date
    var isOn: Int
}

// MARK: - Main Container
struct TimeDataSeries {
    
    // Arrays for Charts
    var humidityDataSeries: [HumidityDataPoint] = []
    var ambientTemperatureDataSeries: [TemperatureDataPoint] = []
    var temperatureDataSeries: [TemperatureDataPoint] = []
    var temperatureFilteredDataSeries: [TemperatureDataPoint] = []
    var surfaceVentilationDataSeries: [OnOffDataPoint] = []
    var refillInProgressDataSeries: [OnOffDataPoint] = []
    var pHDataSeries: [pHDataPoint] = []
    var pHFilteredDataSeries: [pHDataPoint] = []
    var conductivityDataSeries: [ConductivityDataPoint] = []
    var conductivityFilteredDataSeries: [ConductivityDataPoint] = []
    var mainTankLevelSwitchPositionDataSeries: [OnOffDataPoint] = []
    var heaterDataSeries: [OnOffDataPoint] = []

    // Constants for Chart Labels
    let humidityDataSeriesName = "Humidity"
    let humidityDataSeriesXUnit = "Date"
    let humidityDataSeriesYUnit = "%"
    
    let ambientTemperatureDataSeriesName = "Ambient temperature"
    let temperatureDataSeriesName = "Temperature"
    
    let temperatureFilteredDataSeriesName = "Temperature filtered"
    let temperatureDataSeriesXUnit = "Date"
    let temperatureDataSeriesYUnit = "°C"
    
    let surfaceVentilationDataSeriesName = "Surface ventilation"
    let surfaceVentilationDataSeriesXUnit = "Date"
    let surfaceVentilationDataSeriesYUnit = "ON/OFF"
    
    let mainTankLevelSwitchPositionDataSeriesName = "Main tank level"
    let mainTankLevelSwitchPositionDataSeriesXUnit = "Date"
    let mainTankLevelSwitchPositionDataSeriesYUnit = "ON/OFF"
    
    let pHDataSeriesName = "pH"
    let pHDataSeriesXUnit = "Date"
    let pHDataSeriesYUnit = "-"
    
    let conductivityDataSeriesName = "Conductivity"
    let conductivityFilteredDataSeriesName = "Conductivity filtered"
    let conductivityDataSeriesXUnit = "Date"
    let conductivityDataSeriesYUnit = "µS/cm"

    let heaterDataSeriesName = "Heater"
    let heaterDataSeriesXUnit = "Date"
    let heaterDataSeriesYUnit = "ON/OFF"

    let refillInProgressDataSeriesName = "Refill in progress"
    let refillInProgressDataSeriesXUnit = "Date"
    let refillInProgressDataSeriesYUnit = "ON/OFF"
    
    let pHFilteredDataSeriesXUnit = "Date"
    let pHFilteredDataSeriesYUnit = "-"
    let pHFilteredDataSeriesName = "pHFiltered"
    
    // Y-Scales (Min, Max)
    var humidityYScale: [Double] = [0.0, 100.0]
    var temperatureYScale: [Double] = [20.0, 30.0]
    var pHYScale: [Double] = [6.0, 8.0]
    var conductivityYScale: [Double] = [40000.0, 60000.0]
    
    // MARK: - Init from Raw Data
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
        let allTemps = (temperatureDataSeries + temperatureFilteredDataSeries + ambientTemperatureDataSeries).map { $0.temperature }
        if let minT = allTemps.min(), let maxT = allTemps.max() {
            temperatureYScale = [floor(minT - 1), ceil(maxT + 1)]
        }
        
        // pH Scale
        let allPH = (pHDataSeries + pHFilteredDataSeries).map { $0.pH }
        if let minP = allPH.min(), let maxP = allPH.max() {
            pHYScale = [floor(minP - 0.2), ceil(maxP + 0.2)]
        }
        
        // Conductivity Scale
        let allCond = (conductivityDataSeries + conductivityFilteredDataSeries).map { $0.conductivity }
        if let minC = allCond.min(), let maxC = allCond.max() {
            conductivityYScale = [floor(minC - 500), ceil(maxC + 500)]
        }
        
        // Humidity Scale
        let allHum = humidityDataSeries.map { $0.humidity }
        if let minH = allHum.min(), let maxH = allHum.max() {
            humidityYScale = [max(0, floor(minH - 5)), min(100, ceil(maxH + 5))]
        }
    }
}
