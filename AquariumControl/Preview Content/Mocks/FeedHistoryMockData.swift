//
//  FeedHistoryMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.10.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */
#if DEBUG
import Foundation
import Observation

@Observable
@MainActor
class FeedHistoryMockData: FeedHistoryDataProvider {
    var feedHistoryData: [FeedEvent] = []
    var historyStartDate: Date? = Calendar.current.date(byAdding: .day, value: -30, to: Date())
    var isFetching: Bool = false
    
    init() {
        // Populate with initial mock data
        generateMockData()
    }
    
    func loadStartDate() async {
        // Mock start date
    }
    
    func loadMoreData() async {
        // Mock loading more data
        let mockEvents = [
            FeedEvent(timestamp: Date().addingTimeInterval(-86400), profileName: "Mock Feed 4", feederOnTime: 15.0, profileId: 4),
            FeedEvent(timestamp: Date().addingTimeInterval(-86400 * 2), profileName: "Mock Feed 5", feederOnTime: 10.0, profileId: 5)
        ]
        self.feedHistoryData.append(contentsOf: mockEvents)
    }
    
    /// Conformance to FeedHistoryDataProvider protocol
    func loadData() async {
        generateMockData()
        
        // Optional: Simulate network latency for UI testing
        try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
    }
    
    private func generateMockData() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        
        // Safely parse mock dates
        let date1 = dateFormatter.date(from: "2023-10-03 07:00:00") ?? Date()
        let date2 = dateFormatter.date(from: "2023-10-03 08:30:00") ?? Date()
        let date3 = dateFormatter.date(from: "2023-10-03 09:00:20") ?? Date()
        
        // Create concrete FeedEvent objects
        self.feedHistoryData = [
            FeedEvent(timestamp: date1, profileName: "Morning Flakes", feederOnTime: 20.0, profileId: 1),
            FeedEvent(timestamp: date2, profileName: "Evening Pellets", feederOnTime: 20.0, profileId: 2),
            FeedEvent(timestamp: date3, profileName: "Morning Flakes", feederOnTime: 20.0, profileId: 1)
        ]
    }
}
#endif
