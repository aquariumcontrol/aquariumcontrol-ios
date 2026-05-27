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

struct FeedEvent: Codable, HistoryEvent {
    var event: FeedHistoryLogEntry

    var id: String {
        "\(event.timestamp)-\(event.idx)"
    }
    
    var timestamp: Date {
        Date(timeIntervalSince1970: Double(event.timestamp) / 1000.0)
    }
    

    enum CodingKeys: String, CodingKey {
        case timestamp, profileName, feederOnTime, profileId
    }
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let timestamp = try container.decode(String.self, forKey: .timestamp)
        let profileName = try container.decode(String.self, forKey: .profileName)
        let feederOnTime = try container.decode(Double.self, forKey: .feederOnTime)
        let profileId = try container.decode(Int.self, forKey: .profileId)
        
        let ts = (DateFormatter.defaultDisplayFormatter.date(from: timestamp) ?? Date()).timeIntervalSince1970 * 1000
        self.event = FeedHistoryLogEntry(timestamp: Int64(ts), feederOnTime: feederOnTime, profileName: profileName, idx: Int32(profileId))
    }
    func encode(to encoder: Encoder) throws {}

    init(event: FeedHistoryLogEntry) {
        self.event = event
    }
    
    // Preview/Mock Init
    init(timestamp: Date, profileName: String, feederOnTime: Double, profileId: Int) {
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        self.event = FeedHistoryLogEntry(timestamp: timestampMs, feederOnTime: feederOnTime, profileName: profileName, idx: Int32(profileId))
    }
}


#if DEBUG
class FeedHistoryMockData: HistoryDataProvider {
    typealias Event = FeedEvent
    
    var historyData: [FeedEvent] = []
    var historyStartDate: Date? = Calendar.current.date(byAdding: .day, value: -30, to: Date())
    var isFetching: Bool = false
    
    init() {
        generateMockData()
    }
    
    func loadStartDate() async {
        // Mock start date
    }
    
    func loadMoreData() async {
        let mockEvents = [
            FeedEvent(timestamp: Date().addingTimeInterval(-86400), profileName: "Mock Feed 4", feederOnTime: 15.0, profileId: 4),
            FeedEvent(timestamp: Date().addingTimeInterval(-86400 * 2), profileName: "Mock Feed 5", feederOnTime: 10.0, profileId: 5)
        ]
        self.historyData.append(contentsOf: mockEvents)
    }
    
    func loadData() async {
        generateMockData()
        try? await Task.sleep(nanoseconds: 500_000_000)
    }
    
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