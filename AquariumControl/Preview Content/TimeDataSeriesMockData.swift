//
//  TimeDataSeriesMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 12.10.23.
//

import Foundation

class TimeDataSeriesMockData: TimeDataSeriesDataProvider {
    var displayData: TimeDataSeries
    private let booleanTrueVal: Int = 1
    private let booleanFalseVal: Int = 0

    private let dateFormatter = DateFormatter()
    
    init() {
        dateFormatter.dateFormat = "YYYY-MM-dd HH:mm"
        
        let humidityDataSeries = [
            HumidityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), humidity: 66),
            HumidityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), humidity: 68),
            HumidityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), humidity: 66),
            HumidityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), humidity: 70)]

        let ambientTemperatureDataSeries = [
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), temperature: 18.2),
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), temperature: 18.4),
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), temperature: 18.9),
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), temperature: 18.0)]
    
        let temperatureDataSeries = [
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), temperature: 24.2),
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), temperature: 22.4),
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), temperature: 22.9),
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), temperature: 26.0)]

        let temperatureFilteredDataSeries = [
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), temperature: 22.3),
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), temperature: 22.5),
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), temperature: 22.6),
            TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), temperature: 22.3)]

        let surfaceVentilationDataSeries = [
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), isOn: booleanTrueVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), isOn: booleanTrueVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), isOn: booleanFalseVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), isOn: booleanTrueVal)]
    
        let refillInProgressDataSeries = [
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), isOn: booleanTrueVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), isOn: booleanFalseVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), isOn: booleanTrueVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), isOn: booleanFalseVal)]
    
        let pHDataSeries = [
            pHDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), pH: 7.2),
            pHDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), pH: 7.4),
            pHDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), pH: 7.9),
            pHDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), pH: 7.0)]

        let pHFilteredDataSeries = [
            pHDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), pH: 7.2),
            pHDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), pH: 7.2),
            pHDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), pH: 7.2),
            pHDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), pH: 7.2)]

        let conductivityDataSeries = [
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), conductivity: 50022.2),
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), conductivity: 50022.4),
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), conductivity: 50022.9),
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), conductivity: 50022.0)]

        let conductivityFilteredDataSeries = [
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), conductivity: 50022.3),
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), conductivity: 50022.5),
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), conductivity: 50022.6),
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), conductivity: 50022.3)]

        let conductivityFilteredCompensatedDataSeries = [
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), conductivity: 50020.3),
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), conductivity: 50020.5),
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), conductivity: 50020.6),
            ConductivityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), conductivity: 50020.3)]

        let mainTankLevelSwitchPositionDataSeries = [
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), isOn: booleanTrueVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), isOn: booleanFalseVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), isOn: booleanTrueVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), isOn: booleanFalseVal)]
    
        let heaterDataSeries = [
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), isOn: booleanTrueVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), isOn: booleanFalseVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), isOn: booleanFalseVal),
            OnOffDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), isOn: booleanFalseVal)]
        
        displayData = TimeDataSeries(
            humidityDataSeries: humidityDataSeries,
            ambientTemperatureDataSeries: ambientTemperatureDataSeries,
            temperatureDataSeries: temperatureDataSeries,
            temperatureFilteredDataSeries: temperatureFilteredDataSeries,
            surfaceVentilationDataSeries: surfaceVentilationDataSeries,
            refillInProgressDataSeries: refillInProgressDataSeries,
            pHDataSeries: pHDataSeries,
            pHFilteredDataSeries: pHFilteredDataSeries,
            conductivityDataSeries: conductivityDataSeries,
            conductivityFilteredDataSeries: conductivityFilteredDataSeries,
            conductivityFilteredCompensatedDataSeries: conductivityFilteredCompensatedDataSeries,
            mainTankLevelSwitchPositionDataSeries: mainTankLevelSwitchPositionDataSeries,
            heaterDataSeries: heaterDataSeries)
    }
    
}
