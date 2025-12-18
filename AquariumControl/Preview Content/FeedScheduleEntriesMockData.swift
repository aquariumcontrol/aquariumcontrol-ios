//
//  FeedScheduleEntriesMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 08.10.23.
//

import Foundation

@MainActor
class FeedScheduleEntriesMockData: ObservableObject, FeedScheduleEntriesProvider {
    // MARK: - Protocol Conformance
    @Published var feedScheduleEntries: [FeedScheduleEntry] = []
    
    init() {
        // Populate with initial data for previews
        generateMockData()
    }
    
    /// Conformance to FeedScheduleEntriesProvider protocol
    func loadData() async {
        // Refresh or re-generate mock data
        generateMockData()
        
        // Optional: Simulate network latency for UI testing
        try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
    }
    
    private func generateMockData() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        
        // Safely parse mock dates
        let date1 = dateFormatter.date(from: "2023-10-15 08:00:00") ?? Date()
        let date2 = dateFormatter.date(from: "2023-10-15 12:30:00") ?? Date()
        let date3 = dateFormatter.date(from: "2023-10-15 18:45:00") ?? Date()

        // Initialize using the refactored FeedScheduleEntry model
        self.feedScheduleEntries = [
            FeedScheduleEntry(
                timestamp: date1,
                profileName: "Morning Flakes",
                profileId: 1,
                isDaily: true,
                isWeekly: false
            ),
            FeedScheduleEntry(
                timestamp: date2,
                profileName: "Afternoon Pellets",
                profileId: 2,
                isDaily: false,
                isWeekly: true
            ),
            FeedScheduleEntry(
                timestamp: date3,
                profileName: "Evening Mix",
                profileId: 3,
                isDaily: true,
                isWeekly: true
            )
        ]
    }
}
