//
//  DisplayDataSample.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.08.23.
//

import Foundation

struct TimeDataSeriesSample {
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

    init(displayDataStringSample: TimeDataSeriesStringSample, dateFormatter: DateFormatter) {
        timestamp=dateFormatter.date(from: displayDataStringSample.Timestamp) ?? Date()
        temperature=Double(displayDataStringSample.Temperature) ?? 0.0
        temperatureFiltered=Double(displayDataStringSample.TemperatureFiltered) ?? 0.0
        pH=Double(displayDataStringSample.pH) ?? 0.0
        pHFiltered=Double(displayDataStringSample.pHFiltered) ?? 0.0
        conductivity=Double(displayDataStringSample.Conductivity) ?? 00.0
        conductivityFiltered=Double(displayDataStringSample.ConductivityFiltered) ?? 0.0
        conductivityFilteredCompensated=Double(displayDataStringSample.ConductivityCompensated) ?? 0.0
        refillInProgress=Int(displayDataStringSample.RefillInProgress) ?? 0
        mainTankLevel=Int(displayDataStringSample.MainTankLevelSwitchStatus) ?? 0
        surfaceVentilation=Int(displayDataStringSample.SurfaceVentilation) ?? 0
        temperatureAmbient=Double(displayDataStringSample.AmbTemp) ?? 0.0
        humidityAmbient=Double(displayDataStringSample.AmbHum) ?? 0.0
        heater=Int(displayDataStringSample.Heater) ?? 0
    }
}
