//
//  OverviewGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
//

import Foundation

@MainActor class TimeDataSeriesGetData: TimeDataSeriesDataProvider {
    @Published var displayData: TimeDataSeries
    
    func setDisplayData(displayData: TimeDataSeries) {
        self.displayData = displayData
    }

    init(serverProfile : ServerProfile) {
        self.displayData = TimeDataSeries()
        let dateNow = Date()
        let date24hAgo = Calendar.current.date(byAdding: .day, value: -1, to: dateNow)
        let dateFormatter = DateFormatter()
        let timeFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        timeFormatter.dateFormat = "HH:mm:ss"
        
        let dateString24hAgo = dateFormatter.string(from: date24hAgo!)
        let timeString       = timeFormatter.string(from: date24hAgo!)
        let dateStringNow    = dateFormatter.string(from: dateNow)
        
        let subPageString = "getDataStartStop.php?startdate=\(dateString24hAgo)&starttime=\(timeString)&stopdate=\(dateStringNow)&stoptime=\(timeString)&resolution=day"
        //print("DisplayGetData: subPageString=\(subPageString)")
        
        GetData().decoded([TimeDataSeriesStringSample].self, serverProfile: serverProfile, subPage: subPageString) {
            data in
            var humidityDataSeries=[HumidityDataPoint]()
            var ambientTemperatureDataSeries=[TemperatureDataPoint]()
            var temperatureDataSeries=[TemperatureDataPoint]()
            var temperatureFilteredDataSeries=[TemperatureDataPoint]()
            var surfaceVentilationDataSeries=[OnOffDataPoint]()
            var refillInProgressDataSeries=[OnOffDataPoint]()
            var pHDataSeries=[pHDataPoint]()
            var pHFilteredDataSeries=[pHDataPoint]()
            var conductivityDataSeries=[ConductivityDataPoint]()
            var conductivityFilteredDataSeries=[ConductivityDataPoint]()
            var conductivityFilteredCompensatedDataSeries=[ConductivityDataPoint]()
            var mainTankLevelSwitchPositionDataSeries=[OnOffDataPoint]()
            var heaterDataSeries=[OnOffDataPoint]()
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            for stringSample in data {
                let displayDataSample = TimeDataSeriesSample(displayDataStringSample: stringSample, dateFormatter: dateFormatter)
                
                humidityDataSeries.append(HumidityDataPoint(date: displayDataSample.timestamp, humidity: displayDataSample.humidityAmbient))
                ambientTemperatureDataSeries.append(TemperatureDataPoint(date: displayDataSample.timestamp, temperature: displayDataSample.temperatureAmbient))
                temperatureDataSeries.append(TemperatureDataPoint(date: displayDataSample.timestamp, temperature: displayDataSample.temperature))
                temperatureFilteredDataSeries.append(TemperatureDataPoint(date: displayDataSample.timestamp, temperature: displayDataSample.temperatureFiltered))
                surfaceVentilationDataSeries.append(OnOffDataPoint(date: displayDataSample.timestamp, isOn: displayDataSample.surfaceVentilation))
                pHDataSeries.append(pHDataPoint(date: displayDataSample.timestamp, pH: displayDataSample.pH))
                pHFilteredDataSeries.append(pHDataPoint(date: displayDataSample.timestamp, pH: displayDataSample.pHFiltered))
                conductivityDataSeries.append(ConductivityDataPoint(date: displayDataSample.timestamp, conductivity: displayDataSample.conductivity))
                conductivityFilteredDataSeries.append(ConductivityDataPoint(date: displayDataSample.timestamp, conductivity: displayDataSample.conductivityFiltered))
                conductivityFilteredCompensatedDataSeries.append(ConductivityDataPoint(date: displayDataSample.timestamp, conductivity: displayDataSample.conductivityFilteredCompensated))
                mainTankLevelSwitchPositionDataSeries.append(OnOffDataPoint(date: displayDataSample.timestamp, isOn: displayDataSample.mainTankLevel))
                heaterDataSeries.append(OnOffDataPoint(date: displayDataSample.timestamp, isOn: displayDataSample.heater))
                refillInProgressDataSeries.append(OnOffDataPoint(date: displayDataSample.timestamp, isOn: displayDataSample.refillInProgress))
            }
            let displayData = TimeDataSeries(humidityDataSeries: humidityDataSeries, ambientTemperatureDataSeries: ambientTemperatureDataSeries, temperatureDataSeries: temperatureDataSeries, temperatureFilteredDataSeries: temperatureFilteredDataSeries, surfaceVentilationDataSeries: surfaceVentilationDataSeries, refillInProgressDataSeries: refillInProgressDataSeries, pHDataSeries: pHDataSeries, pHFilteredDataSeries: pHFilteredDataSeries, conductivityDataSeries: conductivityDataSeries, conductivityFilteredDataSeries: conductivityFilteredDataSeries, conductivityFilteredCompensatedDataSeries: conductivityFilteredCompensatedDataSeries, mainTankLevelSwitchPositionDataSeries: mainTankLevelSwitchPositionDataSeries, heaterDataSeries: heaterDataSeries)
            Task {
                self.setDisplayData(displayData: displayData)
            }
        }
    }
}
