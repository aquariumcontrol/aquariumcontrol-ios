//
//  RefillEvent.swift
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

struct RefillEvent: Codable, HistoryEvent {
    var event: RefillHistoryLogEntry

    var id: String {
        "\(event.timestamp)"
    }
    
    var timestamp: Date {
        Date(timeIntervalSince1970: Double(event.timestamp) / 1000.0)
    }
    
    enum CodingKeys: String, CodingKey {
        case timestamp, duration, volume
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let volume = try container.decode(Double.self, forKey: .volume)
        let duration = try container.decode(Double.self, forKey: .duration)
        let dateString = try container.decode(String.self, forKey: .timestamp)
        let timestampMs = Int64((DateFormatter.defaultDisplayFormatter.date(from: dateString) ?? Date()).timeIntervalSince1970 * 1000)
        
        event = RefillHistoryLogEntry(timestamp: timestampMs, duration: duration, volume: volume)
    }
    
    init(timestamp: Date, duration: Double, volume: Double) {
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        event = RefillHistoryLogEntry(timestamp: timestampMs, duration: duration, volume: volume)
    }
    
    func encode(to encoder: Encoder) throws {}
}

#if DEBUG
import Observation

@MainActor
@Observable
class RefillHistoryMockData: HistoryDataProvider {
    typealias Event = RefillEvent
    
    var historyData: [RefillEvent] = []
    var historyStartDate: Date?
    var isFetching: Bool = false
    
        init() {
        // Timezone-independent definition using the project's default UTC formatter
        let fixedDate = DateFormatter.defaultDisplayFormatter.date(from: "2024-01-01 12:00:00") ?? Date()
        
        self.historyData = [
            RefillEvent(timestamp: fixedDate, duration: 300, volume: 1.5),
            RefillEvent(timestamp: fixedDate.addingTimeInterval(-3600), duration: 250, volume: 1.2)
        ]
        self.historyStartDate = fixedDate.addingTimeInterval(-86400 * 30)
    }
    
    func loadStartDate() async {}
    func loadMoreData() async {}
    func loadData() async {}
}
#endif
