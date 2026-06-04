//
//  FeedEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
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

import Foundation
import SharedAquariumControl

/// Represents a feeding event in the history.
struct FeedEvent: Codable, HistoryEvent {
    /// The underlying feed history log entry.
    var event: FeedHistoryLogEntry

    /// A unique identifier for the feeding event.
    var id: String {
        "\(event.timestamp)-\(event.idx)"
    }
    
    /// The timestamp of the feeding event.
    var timestamp: Date {
        Date(timeIntervalSince1970: Double(event.timestamp) / 1000.0)
    }
    

    /// Keys used for encoding and decoding the feed event.
    enum CodingKeys: String, CodingKey {
        case timestamp, profileName, feederOnTime, profileId
    }
    
    /// Initializes a feed event from a decoder.
    /// - Parameter decoder: The decoder to read data from.
    /// - Throws: An error if decoding fails.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let timestamp = try container.decode(String.self, forKey: .timestamp)
        let profileName = try container.decode(String.self, forKey: .profileName)
        let feederOnTime = try container.decode(Double.self, forKey: .feederOnTime)
        let profileId = try container.decode(Int.self, forKey: .profileId)
        
        let ts = (DateFormatter.defaultDisplayFormatter.date(from: timestamp) ?? Date()).timeIntervalSince1970 * 1000
        self.event = FeedHistoryLogEntry(timestamp: Int64(ts), feederOnTime: feederOnTime, profileName: profileName, idx: Int32(profileId))
    }
    
    /// Encodes the feed event to an encoder.
    /// - Parameter encoder: The encoder to write data to.
    /// - Throws: An error if encoding fails.
    func encode(to encoder: Encoder) throws {}

    /// Initializes a feed event with a log entry.
    /// - Parameter event: The log entry to wrap.
    init(event: FeedHistoryLogEntry) {
        self.event = event
    }
    
    /// Initializes a feed event for preview or mock purposes.
    /// - Parameters:
    ///   - timestamp: The timestamp of the event.
    ///   - profileName: The name of the feed profile.
    ///   - feederOnTime: The duration the feeder was on.
    ///   - profileId: The identifier of the feed profile.
    init(timestamp: Date, profileName: String, feederOnTime: Double, profileId: Int) {
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        self.event = FeedHistoryLogEntry(timestamp: timestampMs, feederOnTime: feederOnTime, profileName: profileName, idx: Int32(profileId))
    }
}


#if DEBUG
/// A mock data provider for feed history used in previews and tests.
class FeedHistoryMockData: HistoryDataProvider {
    /// The type of event provided by this mock.
    typealias Event = FeedEvent
    
    /// The history data managed by the mock provider.
    var historyData: [FeedEvent] = []
    /// The start date for the history data.
    var historyStartDate: Date? = Calendar.current.date(byAdding: .day, value: -30, to: Date())
    /// Indicates whether data is currently being fetched.
    var isFetching: Bool = false
    
    /// Initializes the mock data provider and generates initial mock data.
    init() {
        generateMockData()
    }
    
    /// Loads the start date for the history.
    func loadStartDate() async {
        // Mock start date
    }
    
    /// Loads more history data asynchronously.
    func loadMoreData() async {
        let mockEvents = [
            FeedEvent(timestamp: Date().addingTimeInterval(-86400), profileName: "Mock Feed 4", feederOnTime: 15.0, profileId: 4),
            FeedEvent(timestamp: Date().addingTimeInterval(-86400 * 2), profileName: "Mock Feed 5", feederOnTime: 10.0, profileId: 5)
        ]
        self.historyData.append(contentsOf: mockEvents)
    }
    
    /// Loads the initial history data asynchronously.
    func loadData() async {
        generateMockData()
        try? await Task.sleep(nanoseconds: 500_000_000)
    }
    
    /// Generates initial mock data for the history.
    private func generateMockData() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        
        let date1 = dateFormatter.date(from: "2023-10-03 07:00:00") ?? Date()
        let date2 = dateFormatter.date(from: "2023-10-03 08:30:00") ?? Date()
        let date3 = dateFormatter.date(from: "2023-10-03 09:00:20") ?? Date()
        
        self.historyData = [
            FeedEvent(timestamp: date1, profileName: "Morning Flakes", feederOnTime: 20.0, profileId: 1),
            FeedEvent(timestamp: date2, profileName: "Evening Pellets", feederOnTime: 20.0, profileId: 2),
            FeedEvent(timestamp: date3, profileName: "Morning Flakes", feederOnTime: 20.0, profileId: 1)
        ]
    }
}
#endif
