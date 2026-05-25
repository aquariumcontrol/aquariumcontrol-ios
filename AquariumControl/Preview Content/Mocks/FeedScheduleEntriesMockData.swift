//
//  FeedScheduleEntriesMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 08.10.23.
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
@testable import AquariumControl

@Observable
@MainActor
class FeedScheduleEntriesMockData: FeedScheduleEntriesProvider {
    // MARK: - Protocol Conformance
    var feedScheduleEntries: [FeedScheduleEntryContainer] = []
    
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
        dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)
        
        // Safely parse mock dates
        let date1 = dateFormatter.date(from: "2023-10-15 08:00:00") ?? Date()
        let date2 = dateFormatter.date(from: "2023-10-15 12:30:00") ?? Date()
        let date3 = dateFormatter.date(from: "2023-10-15 18:45:00") ?? Date()

        // Initialize using the refactored FeedScheduleEntry model
        self.feedScheduleEntries = [
            FeedScheduleEntryContainer(
                timestamp: date1,
                profileName: "Morning Flakes",
                profileId: 1,
                isDaily: true,
                isWeekly: false
            ),
            FeedScheduleEntryContainer(
                timestamp: date2,
                profileName: "Afternoon Pellets",
                profileId: 2,
                isDaily: false,
                isWeekly: true
            ),
            FeedScheduleEntryContainer(
                timestamp: date3,
                profileName: "Evening Mix",
                profileId: 3,
                isDaily: true,
                isWeekly: true
            )
        ]
    }
}
#endif
