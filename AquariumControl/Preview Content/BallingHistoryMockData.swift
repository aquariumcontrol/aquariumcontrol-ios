//
//  BallingHistoryMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

class BallingHistoryMockData: BallingHistoryDataProvider {
    var ballingHistoryData: [BallingEvent]
    
    init() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "YYYY-MM-dd HH:mm:ss"
        
        let date1 = dateFormatter.date(from: "2023-10-15 08:00:00")
        let date2 = dateFormatter.date(from: "2023-10-15 08:10:00")
        let date3 = dateFormatter.date(from: "2023-10-15 08:20:00")

        ballingHistoryData = [BallingEvent]()
        
        ballingHistoryData.append(BallingEvent(timestamp: date1!, pumpId: 1, dosingVolume: 0.5, label: "PvLbl1"))
        ballingHistoryData.append(BallingEvent(timestamp: date2!, pumpId: 2, dosingVolume: 0.6, label: "PvLbl2"))
        ballingHistoryData.append(BallingEvent(timestamp: date3!, pumpId: 3, dosingVolume: 0.7, label: "PvLbl3"))
    }
}
