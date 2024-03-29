//
//  RefillHistoryMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

class RefillHistoryMockData: RefillHistoryDataProvider {
    @MainActor var refillHistoryData: [RefillEvent]
    
    init() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "YYYY-MM-dd HH:mm:ss"
        
        let date1 = dateFormatter.date(from: "2023-10-15 08:00:00")
        let date2 = dateFormatter.date(from: "2023-10-15 08:10:00")
        let date3 = dateFormatter.date(from: "2023-10-15 08:20:00")
        
        refillHistoryData = [RefillEvent]()
        refillHistoryData.append(RefillEvent(timestamp: date1!, duration: 5, volume: 0.4))
        refillHistoryData.append(RefillEvent(timestamp: date2!, duration: 6, volume: 0.5))
        refillHistoryData.append(RefillEvent(timestamp: date3!, duration: 7, volume: 0.6))
    }
}
