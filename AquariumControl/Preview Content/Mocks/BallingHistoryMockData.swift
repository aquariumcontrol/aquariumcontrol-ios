//
//  BallingHistoryMockData.swift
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
class BallingHistoryMockData: BallingHistoryDataProvider {
    var ballingHistoryData: [BallingEvent] = []
    var historyStartDate: Date? = Calendar.current.date(byAdding: .day, value: -30, to: Date())
    var isFetching: Bool = false
    
    init() {
        generateMockData()
    }
    
    func loadStartDate() async {
        // Mock start date
    }
    
    func loadMoreData() async {
        // Mock loading more data
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        
        let mockEvents = [
            BallingEvent(timestamp: Date().addingTimeInterval(-86400), pumpId: 1, dosingVolume: 0.5, label: "Calcium"),
            BallingEvent(timestamp: Date().addingTimeInterval(-86400 * 2), pumpId: 2, dosingVolume: 0.6, label: "Magnesium")
        ]
        self.ballingHistoryData.append(contentsOf: mockEvents)
    }
    
    /// Simulates loading data from the API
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

        // Populate mock data with realistic labels for Balling dosing
        self.ballingHistoryData = [
            BallingEvent(timestamp: date1, pumpId: 1, dosingVolume: 0.5, label: "Calcium"),
            BallingEvent(timestamp: date2, pumpId: 2, dosingVolume: 0.6, label: "Magnesium"),
            BallingEvent(timestamp: date3, pumpId: 3, dosingVolume: 0.7, label: "KH")
        ]
    }
}
#endif
