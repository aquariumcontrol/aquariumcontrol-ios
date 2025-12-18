//
//  BallingHistoryMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

@MainActor
class BallingHistoryMockData: ObservableObject, BallingHistoryDataProvider {
    @Published var ballingHistoryData: [BallingEvent] = []
    
    init() {
        // Data can be pre-populated or loaded via loadData()
    }
    
    /// Simulates loading data from the API
    func loadData() async {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        
        // Mock timestamps
        let date1 = dateFormatter.date(from: "2023-10-15 08:00:00") ?? Date()
        let date2 = dateFormatter.date(from: "2023-10-15 08:10:00") ?? Date()
        let date3 = dateFormatter.date(from: "2023-10-15 08:20:00") ?? Date()

        // Populate mock data with realistic labels for Balling dosing
        self.ballingHistoryData = [
            BallingEvent(timestamp: date1, pumpId: 1, dosingVolume: 0.5, label: "Calcium"),
            BallingEvent(timestamp: date2, pumpId: 2, dosingVolume: 0.6, label: "Magnesium"),
            BallingEvent(timestamp: date3, pumpId: 3, dosingVolume: 0.7, label: "KH")
        ]
    }
}
