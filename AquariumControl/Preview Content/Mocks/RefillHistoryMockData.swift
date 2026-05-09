//
//  RefillHistoryMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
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
class RefillHistoryMockData: RefillHistoryDataProvider {
    var refillHistoryData: [RefillEvent] = []
    var historyStartDate: Date? = Calendar.current.date(byAdding: .day, value: -30, to: Date())
    var isFetching: Bool = false
    
    init() {
        // Initial setup for the mock
        generateMockData()
    }
    
    func loadStartDate() async {
        // Mock start date
    }
    
    func loadMoreData() async {
        // Mock loading more data
        let mockEvents = [
            RefillEvent(timestamp: Date().addingTimeInterval(-86400 * 3), duration: 10, volume: 1.2),
            RefillEvent(timestamp: Date().addingTimeInterval(-86400 * 4), duration: 12, volume: 1.5)
        ]
        self.refillHistoryData.append(contentsOf: mockEvents)
    }
    
    /// Conformance to RefillHistoryDataProvider protocol
    func loadData() async {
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
#endif
