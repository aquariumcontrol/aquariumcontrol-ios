//
//  HeatingData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

class HeatingDailyStatsMockData: HeatingDailyStatsDataProvider {
    var heatingDailyStatsStringData = [HeatingDailyStatsStringData]()
    
    var heatingDailyStatsData = [HeatingDailyStatsData]()
    
    @MainActor var heatingStatsData: HeatingStatsData;
    
    init() {
        let heatingDailyStatsStringDataDay1 = HeatingDailyStatsStringData(Date: "2023-10-01", Energy: "1.0", AmbientTempAverage: "24.0", WaterTempAverage: "26.0", HeatingControlRuntime: "9999")
        let heatingDailyStatsStringDataDay2 = HeatingDailyStatsStringData(Date: "2023-10-02", Energy: "0.9", AmbientTempAverage: "24.5", WaterTempAverage: "25.1", HeatingControlRuntime: "9998")
        let heatingDailyStatsStringDataDay3 = HeatingDailyStatsStringData(Date: "2023-10-03", Energy: "1.2", AmbientTempAverage: "24.2", WaterTempAverage: "25.3", HeatingControlRuntime: "9997")
        let heatingDailyStatsStringDataDay4 = HeatingDailyStatsStringData(Date: "2023-10-04", Energy: "0.0", AmbientTempAverage: "24.4", WaterTempAverage: "25.0", HeatingControlRuntime: "9996")
        
        heatingDailyStatsStringData.append(heatingDailyStatsStringDataDay1)
        heatingDailyStatsStringData.append(heatingDailyStatsStringDataDay2)
        heatingDailyStatsStringData.append(heatingDailyStatsStringDataDay3)
        heatingDailyStatsStringData.append(heatingDailyStatsStringDataDay4)
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"

        let heatingDailyStatsDataDay1 = HeatingDailyStatsData(heatingDailyStatsStringData: heatingDailyStatsStringDataDay1, dateFormatter: dateFormatter)
        let heatingDailyStatsDataDay2 = HeatingDailyStatsData(heatingDailyStatsStringData: heatingDailyStatsStringDataDay2, dateFormatter: dateFormatter)
        let heatingDailyStatsDataDay3 = HeatingDailyStatsData(heatingDailyStatsStringData: heatingDailyStatsStringDataDay3, dateFormatter: dateFormatter)
        let heatingDailyStatsDataDay4 = HeatingDailyStatsData(heatingDailyStatsStringData: heatingDailyStatsStringDataDay4, dateFormatter: dateFormatter)
        
        heatingDailyStatsData.append(heatingDailyStatsDataDay1)
        heatingDailyStatsData.append(heatingDailyStatsDataDay2)
        heatingDailyStatsData.append(heatingDailyStatsDataDay3)
        heatingDailyStatsData.append(heatingDailyStatsDataDay4)

        var ambientTempDailyStatsDataSeries=[DailyStatsDataPoint]()
        var waterTempDailyStatsDataSeries=[DailyStatsDataPoint]()
        var energyDailyStatsDataSeries=[DailyStatsDataPoint]()

        // Day 1
        ambientTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay1.date, dailyStatsValue: heatingDailyStatsDataDay1.ambientTempAverage))
        waterTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay1.date, dailyStatsValue: heatingDailyStatsDataDay1.waterTempAverage))
        energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay1.date, dailyStatsValue: heatingDailyStatsDataDay1.energy))
        // Day 2
        ambientTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay2.date, dailyStatsValue: heatingDailyStatsDataDay2.ambientTempAverage))
        waterTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay2.date, dailyStatsValue: heatingDailyStatsDataDay2.waterTempAverage))
        energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay2.date, dailyStatsValue: heatingDailyStatsDataDay2.energy))
        // Day 3
        ambientTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay3.date, dailyStatsValue: heatingDailyStatsDataDay3.ambientTempAverage))
        waterTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay3.date, dailyStatsValue: heatingDailyStatsDataDay3.waterTempAverage))
        energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay3.date, dailyStatsValue: heatingDailyStatsDataDay3.energy))
        // Day 4
        ambientTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay4.date, dailyStatsValue: heatingDailyStatsDataDay4.ambientTempAverage))
        waterTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay4.date, dailyStatsValue: heatingDailyStatsDataDay4.waterTempAverage))
        energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: heatingDailyStatsDataDay4.date, dailyStatsValue: heatingDailyStatsDataDay4.energy))

        heatingStatsData = HeatingStatsData(ambientTemperatureDailyStatsDataSeries: ambientTempDailyStatsDataSeries, waterTemperatureDailyStatsDataSeries: waterTempDailyStatsDataSeries, energyDailyStatsDataSeries: energyDailyStatsDataSeries)
    }
}
