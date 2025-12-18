//
//  RefillHistoryMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

@MainActor
class RefillHistoryMockData: ObservableObject, RefillHistoryDataProvider {
    // Conforming to RefillHistoryDataProvider protocol
    @Published var refillHistoryData: [RefillEvent] = []
    
    init() {
        // Initial setup for the mock
        generateMockData()
    }
    
    /// Conformance to RefillHistoryDataProvider protocol
    func loadData() async {
        // Refresh or re-generate mock data
        generateMockData()
        
        // Optional: Simulate network latency for UI testing
        try? await Task.sleep(nanoseconds: 500_000_000)
    }
    
    private func generateMockData() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        
        // Mock timestamps
        let date1 = dateFormatter.date(from: "2023-10-15 08:00:00") ?? Date()
        let date2 = dateFormatter.date(from: "2023-10-15 08:10:00") ?? Date()
        let date3 = dateFormatter.date(from: "2023-10-15 08:20:00") ?? Date()
        
        // Populate the data series
        self.refillHistoryData = [
            RefillEvent(timestamp: date1, duration: 5, volume: 0.4),
            RefillEvent(timestamp: date2, duration: 6, volume: 0.5),
            RefillEvent(timestamp: date3, duration: 7, volume: 0.6)
        ]
    }
}
