//
//  OverviewGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
//

import Foundation

@MainActor class DisplayGetData: ObservableObject {
    @Published var displayData: DisplayData
    
    func setDisplayData(displayData: DisplayData) {
        self.displayData = displayData
    }

    init(serverProfile : ServerProfile) {
        self.displayData = DisplayData()
        GetData().decoded([DisplayDataStringSample].self, serverProfile: serverProfile, subPage: "getDataStartStop.php?startdate=2023-08-13&starttime=13:00:31&stopdate=2023-08-14&stoptime=13:00:31&resolution=day") {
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
                let displayDataSample = DisplayDataSample(displayDataStringSample: stringSample, dateFormatter: dateFormatter)
                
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
            let displayData = DisplayData(humidityDataSeries: humidityDataSeries, ambientTemperatureDataSeries: ambientTemperatureDataSeries, temperatureDataSeries: temperatureDataSeries, temperatureFilteredDataSeries: temperatureFilteredDataSeries, surfaceVentilationDataSeries: surfaceVentilationDataSeries, refillInProgressDataSeries: refillInProgressDataSeries, pHDataSeries: pHDataSeries, pHFilteredDataSeries: pHFilteredDataSeries, conductivityDataSeries: conductivityDataSeries, conductivityFilteredDataSeries: conductivityFilteredDataSeries, conductivityFilteredCompensatedDataSeries: conductivityFilteredCompensatedDataSeries, mainTankLevelSwitchPositionDataSeries: mainTankLevelSwitchPositionDataSeries, heaterDataSeries: heaterDataSeries)
            Task {
                self.setDisplayData(displayData: displayData)
            }
        }
    }
}
