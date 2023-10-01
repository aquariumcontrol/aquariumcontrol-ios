//
//  HeatingGetDailyStatsData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
//

import Foundation

@MainActor class HeatingGetDailyStatsData: HeatingDailyStatsDataProvider {
    @Published var heatingDailyStatsStringData: [HeatingDailyStatsStringData]
    @Published var heatingDailyStatsData: [HeatingDailyStatsData]
    @Published var heatingStatsData: HeatingStatsData
    
    func setHeatingDailyStatsData(heatingDailyStatsData: [HeatingDailyStatsData]) {
        self.heatingDailyStatsData = heatingDailyStatsData
    }
    
    init(serverProfile: ServerProfile?) {
        guard
            let serverProfile = serverProfile
        else {
            heatingDailyStatsStringData = [HeatingDailyStatsStringData]()
            heatingDailyStatsData = [HeatingDailyStatsData]()
            heatingStatsData = HeatingStatsData()
            print ("HeatingGetDailyStatsData: Invalid server profile.")
            return
        }
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"

        let subPage = "getHeatingStats.php"
        
        self.heatingDailyStatsData = [HeatingDailyStatsData]()
        self.heatingDailyStatsStringData = [HeatingDailyStatsStringData]()
        self.heatingStatsData = HeatingStatsData()

        GetData().decoded([HeatingDailyStatsStringData].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempHeatingDailyStatsData = [HeatingDailyStatsData]()

            var ambientTempDailyStatsDataSeries=[DailyStatsDataPoint]()
            var waterTempDailyStatsDataSeries=[DailyStatsDataPoint]()
            var energyDailyStatsDataSeries=[DailyStatsDataPoint]()

            for stringSample in data {
                let newDailyStats = HeatingDailyStatsData(heatingDailyStatsStringData: stringSample, dateFormatter: dateFormatter)
                tempHeatingDailyStatsData.append(newDailyStats)
                ambientTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: newDailyStats.date, dailyStatsValue: newDailyStats.ambientTempAverage))
                waterTempDailyStatsDataSeries.append(DailyStatsDataPoint(date: newDailyStats.date, dailyStatsValue: newDailyStats.waterTempAverage))
                energyDailyStatsDataSeries.append(DailyStatsDataPoint(date: newDailyStats.date, dailyStatsValue: newDailyStats.energy))
            }
            //print("HeatingGetDailyStatsData: received \(energyDailyStatsDataSeries.count) elements.")
            
            Task {
                self.setHeatingDailyStatsData(heatingDailyStatsData: tempHeatingDailyStatsData)
                self.heatingStatsData = HeatingStatsData(ambientTemperatureDailyStatsDataSeries: ambientTempDailyStatsDataSeries, waterTemperatureDailyStatsDataSeries: waterTempDailyStatsDataSeries, energyDailyStatsDataSeries: energyDailyStatsDataSeries)
            }
        }
    }
}
