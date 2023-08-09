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

class DisplayData {
    private let dateFormatter = DateFormatter()
    var humidityDataSeries: [HumidityDataPoint]
    var temperatureDataSeries: [TemperatureDataPoint]
    
    init () {
        dateFormatter.dateFormat = "yyyy-MM-dd hh:mm"
        
        humidityDataSeries = [HumidityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), humidity: 66),
                              HumidityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), humidity: 68),
                              HumidityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), humidity: 66),
                              HumidityDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), humidity: 70)]
    
        temperatureDataSeries = [TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:00") ?? Date(), temperature: 22.2),
                                 TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:01") ?? Date(), temperature: 22.4),
                                 TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:02") ?? Date(), temperature: 22.9),
                                 TemperatureDataPoint(date: dateFormatter.date(from: "2023-01-01 10:03") ?? Date(), temperature: 22.0)]

    }
}
