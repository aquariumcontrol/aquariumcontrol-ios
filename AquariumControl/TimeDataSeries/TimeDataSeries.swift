//
//  DisplayData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import Foundation

struct TemperatureDataPoint {
    var date: Date
    var temperature: Double
}

struct HumidityDataPoint {
    var date: Date
    var humidity: Double
}

struct pHDataPoint {
    var date: Date
    var pH: Double
}

struct ConductivityDataPoint {
    var date: Date
    var conductivity: Double
}

struct OnOffDataPoint {
    var date: Date
    var isOn: Int
}

struct TimeDataSeries {
    let humidityDataSeries: [HumidityDataPoint]
    let humidityDataSeriesName = "Humidity"
    let humidityDataSeriesXUnit = "Date"
    let humidityDataSeriesYUnit = "%"

    let ambientTemperatureDataSeries: [TemperatureDataPoint]
    let ambientTemperatureDataSeriesName = "Ambient temperature"
    let ambientTemperatureDataSeriesXUnit = "Date"
    let ambientTemperatureDataSeriesYUnit = "°C"

    let temperatureDataSeries: [TemperatureDataPoint]
    let temperatureDataSeriesName = "Temperature"
    let temperatureDataSeriesXUnit = "Date"
    let temperatureDataSeriesYUnit = "°C"

    let temperatureFilteredDataSeries: [TemperatureDataPoint]
    let temperatureFilteredDataSeriesName = "Temperature filtered"
    let temperatureFilteredDataSeriesXUnit = "Date"
    let temperatureFilteredDataSeriesYUnit = "°C"

    let surfaceVentilationDataSeries: [OnOffDataPoint]
    let surfaceVentilationDataSeriesName = "Surface ventilation"
    let surfaceVentilationDataSeriesXUnit = "Date"
    let surfaceVentilationDataSeriesYUnit = "ON/OFF"

    let refillInProgressDataSeries: [OnOffDataPoint]
    let refillInProgressDataSeriesName = "Refill in progress"
    let refillInProgressDataSeriesXUnit = "Date"
    let refillInProgressDataSeriesYUnit = "ON/OFF"

    let pHDataSeries: [pHDataPoint]
    let pHDataSeriesName = "pH"
    let pHDataSeriesXUnit = "Date"
    let pHDataSeriesYUnit = "-"

    let pHFilteredDataSeries: [pHDataPoint]
    let pHFilteredDataSeriesName = "pH filtered"
    let pHFilteredDataSeriesXUnit = "Date"
    let pHFilteredDataSeriesYUnit = "-"

    let conductivityDataSeries: [ConductivityDataPoint]
    let conductivityDataSeriesName = "Conductivity"
    let conductivityDataSeriesXUnit = "Date"
    let conductivityDataSeriesYUnit = "uS/cm"

    let conductivityFilteredDataSeries: [ConductivityDataPoint]
    let conductivityFilteredDataSeriesName = "Conductivity filtered"
    let conductivityFilteredDataSeriesXUnit = "Date"
    let conductivityFilteredDataSeriesYUnit = "uS/cm"

    let conductivityFilteredCompensatedDataSeries: [ConductivityDataPoint]
    let conductivityFilteredCompensatedDataSeriesName = "Conductivity filtered compensated"
    let conductivityFilteredCompensatedDataSeriesXUnit = "Date"
    let conductivityFilteredCompensatedDataSeriesYUnit = "uS/cm"

    let mainTankLevelSwitchPositionDataSeries: [OnOffDataPoint]
    let mainTankLevelSwitchPositionDataSeriesName = "Main tank level"
    let mainTankLevelSwitchPositionDataSeriesXUnit = "Date"
    let mainTankLevelSwitchPositionDataSeriesYUnit = "HIGH/LOW"

    let heaterDataSeries: [OnOffDataPoint]
    let heaterDataSeriesName = "Heater"
    let heaterDataSeriesXUnit = "Date"
    let heaterDataSeriesYUnit = "ON/OFF"

    // default values for numeric scales
    var temperatureYScale = [20.0, 30.0]
    var pHYScale = [6.0, 8.0]
    var conductivityYScale = [40000.0, 60000.0]
    var humidityYScale = [20.0, 80.0]
    
    init (humidityDataSeries: [HumidityDataPoint],
          ambientTemperatureDataSeries: [TemperatureDataPoint],
          temperatureDataSeries: [TemperatureDataPoint],
          temperatureFilteredDataSeries: [TemperatureDataPoint],
          surfaceVentilationDataSeries: [OnOffDataPoint],
          refillInProgressDataSeries: [OnOffDataPoint],
          pHDataSeries: [pHDataPoint],
          pHFilteredDataSeries: [pHDataPoint],
          conductivityDataSeries: [ConductivityDataPoint],
          conductivityFilteredDataSeries: [ConductivityDataPoint],
          conductivityFilteredCompensatedDataSeries: [ConductivityDataPoint],
          mainTankLevelSwitchPositionDataSeries: [OnOffDataPoint],
          heaterDataSeries: [OnOffDataPoint]) {
        // calculation of minimum and maximum values
        self.humidityDataSeries = humidityDataSeries
        let humidityMax = humidityDataSeries.max { $0.humidity < $1.humidity }?.humidity
        let humidityMin = humidityDataSeries.max { $0.humidity > $1.humidity }?.humidity

        self.ambientTemperatureDataSeries = ambientTemperatureDataSeries
        let ambientTemperatureMax = ambientTemperatureDataSeries.max { $0.temperature < $1.temperature }?.temperature
        let ambientTemperatureMin = ambientTemperatureDataSeries.max { $0.temperature > $1.temperature }?.temperature

        self.temperatureDataSeries = temperatureDataSeries
        let temperatureMax = temperatureDataSeries.max { $0.temperature < $1.temperature }?.temperature
        let temperatureMin = temperatureDataSeries.max { $0.temperature > $1.temperature }?.temperature

        self.temperatureFilteredDataSeries = temperatureFilteredDataSeries
        let temperatureFilteredMax = temperatureFilteredDataSeries.max { $0.temperature < $1.temperature }?.temperature
        let temperatureFilteredMin = temperatureFilteredDataSeries.max { $0.temperature > $1.temperature }?.temperature

        self.pHDataSeries = pHDataSeries
        let pHMax = pHDataSeries.max { $0.pH < $1.pH }?.pH
        let pHMin = pHDataSeries.max { $0.pH > $1.pH }?.pH

        self.pHFilteredDataSeries = pHFilteredDataSeries
        let pHFilteredMax = pHFilteredDataSeries.max { $0.pH < $1.pH }?.pH
        let pHFilteredMin = pHFilteredDataSeries.max { $0.pH > $1.pH }?.pH

        self.conductivityDataSeries = conductivityDataSeries
        let conductivityMax = conductivityDataSeries.max { $0.conductivity < $1.conductivity }?.conductivity
        let conductivityMin = conductivityDataSeries.max { $0.conductivity > $1.conductivity }?.conductivity

        self.conductivityFilteredDataSeries = conductivityFilteredDataSeries
        let conductivityFilteredMax = conductivityFilteredDataSeries.max { $0.conductivity < $1.conductivity }?.conductivity
        let conductivityFilteredMin = conductivityFilteredDataSeries.max { $0.conductivity > $1.conductivity }?.conductivity

        self.conductivityFilteredCompensatedDataSeries = conductivityFilteredCompensatedDataSeries
        let conductivityFilteredCompensatedMax = conductivityFilteredCompensatedDataSeries.max { $0.conductivity < $1.conductivity }?.conductivity
        let conductivityFilteredCompensatedMin = conductivityFilteredCompensatedDataSeries.max { $0.conductivity > $1.conductivity }?.conductivity

        self.surfaceVentilationDataSeries = surfaceVentilationDataSeries
        self.refillInProgressDataSeries = refillInProgressDataSeries
        self.mainTankLevelSwitchPositionDataSeries = mainTankLevelSwitchPositionDataSeries
        self.heaterDataSeries = heaterDataSeries
        
        // calculation of scale values: corresponds to min/max in case calculation was succesful, otherwise default values
        humidityYScale[0] = humidityMin ?? 20.0
        humidityYScale[1] = humidityMax ?? 80.0
        temperatureYScale[0] = min(temperatureMin ?? 20.0, ambientTemperatureMin ?? 20.0, temperatureFilteredMin ?? 20.0)
        temperatureYScale[1] = max(temperatureMax ?? 30.0, ambientTemperatureMax ?? 30.0, temperatureFilteredMax ?? 30.0)
        pHYScale[0] = min(pHMin ?? 6.0, pHFilteredMin ?? 6.0)
        pHYScale[1] = max(pHMax ?? 8.0, pHFilteredMax ?? 8.0)
        conductivityYScale[0] = min(conductivityMin ?? 40000.0, conductivityFilteredMin ?? 40000.0, conductivityFilteredCompensatedMin ?? 40000.0)
        conductivityYScale[1] = max(conductivityMax ?? 60000.0, conductivityFilteredMax ?? 60000.0, conductivityFilteredCompensatedMax ?? 60000.0)
    }
    
    init () {
        self.humidityDataSeries=[HumidityDataPoint]()
        self.ambientTemperatureDataSeries=[TemperatureDataPoint]()
        self.temperatureDataSeries=[TemperatureDataPoint]()
        self.temperatureFilteredDataSeries=[TemperatureDataPoint]()
        self.surfaceVentilationDataSeries=[OnOffDataPoint]()
        self.refillInProgressDataSeries=[OnOffDataPoint]()
        self.pHDataSeries=[pHDataPoint]()
        self.pHFilteredDataSeries=[pHDataPoint]()
        self.conductivityDataSeries=[ConductivityDataPoint]()
        self.conductivityFilteredDataSeries=[ConductivityDataPoint]()
        self.conductivityFilteredCompensatedDataSeries=[ConductivityDataPoint]()
        self.mainTankLevelSwitchPositionDataSeries=[OnOffDataPoint]()
        self.heaterDataSeries=[OnOffDataPoint]()
        //print ("DisplayData: Parameter-less initializer called.")
    }    
}
