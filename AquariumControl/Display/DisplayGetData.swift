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
        displayData = DisplayData()
        if (serverProfile.serverAddress != nil) {
            let urlString = "http://\(serverProfile.serverAddress!)/aquarium-web/api/v01/getDataStartStop.php?startdate=2023-08-13&starttime=13:00:31&stopdate=2023-08-14&stoptime=13:00:31&resolution=day"
            let url = URL(string: urlString)
            if (url != nil) {
                let session = URLSession.shared
                let task = session.dataTask(with: url!) { data, response, error in
                    if let data = data {
                            do {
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

                                let decoder = JSONDecoder()
                                let tempStringData = try decoder.decode([DisplayDataStringSample].self, from: data)
                                
                                for stringSample in tempStringData {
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
                                //print("valueData[0].humidity=\(valueData[0].humidityAmbient)")

                                Task {
                                    await self.setDisplayData(displayData: displayData)
                                }
                            } catch {
                                print("DisplayGetData: Downloaded from \(urlString)")
                                print("DisplayGetData: Error when parsing JSON: \(error)")
                                print("DisplayGetData: data=\(data)");
                            }
                        }
                    }
                task.resume()
            } else {
                print("DisplayGetData: could not create URL object. Server address=\(String(describing: serverProfile.serverAddress!))")
            }
        } else {
            print("DisplayGetData: Invalid server profile")
        }
        // this code is called before completion of the task
        // print("DisplayGetData finished.")
    }
}
