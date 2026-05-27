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

struct BallingEvent: Codable, HistoryEvent {   
    var event: BallingHistoryLogEntry

    var id: String {
        "\(event.timestamp)-\(event.pumpId)"
    }

    var timestamp: Date {
        Date(timeIntervalSince1970: Double(event.timestamp) / 1000.0)
    }

    enum CodingKeys: String, CodingKey {
        case timestamp, pumpId, dosingVolume, label
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let label = try container.decode(String.self, forKey: .label)
        let pumpId = try container.decode(Int.self, forKey: .pumpId)
        let dosingVolume = try container.decode(Double.self, forKey: .dosingVolume)
        let dateString = try container.decode(String.self, forKey: .timestamp)
        let timestampMs = Int64((DateFormatter.defaultDisplayFormatter.date(from: dateString) ?? Date()).timeIntervalSince1970 * 1000)
               
        event = BallingHistoryLogEntry(timestamp: timestampMs, pumpId: Int32(pumpId), volume: dosingVolume, label: label)
    }
    
    init(timestamp: Date, pumpId: Int, dosingVolume: Double, label: String) {
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        event = BallingHistoryLogEntry(timestamp: timestampMs, pumpId: Int32(pumpId), volume: dosingVolume, label: label)
    }
    
    func encode(to encoder: Encoder) throws {
        // Dummy for protocol
    }
}

#if DEBUG
import Observation

@MainActor
@Observable
class BallingHistoryMockData: HistoryDataProvider {
    typealias Event = BallingEvent
    var historyData: [BallingEvent] = []
    var historyStartDate: Date?
    var isFetching: Bool = false

    init() {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)!
        let fixedDate = calendar.date(from: DateComponents(year: 2024, month: 1, day: 1, hour: 12, minute: 0, second: 0))!
        
        self.historyData = [
            BallingEvent(timestamp: fixedDate, pumpId: 1, dosingVolume: 10.0, label: "KH"),
            BallingEvent(timestamp: fixedDate.addingTimeInterval(-3600), pumpId: 2, dosingVolume: 5.0, label: "Ca")
        ]
        self.historyStartDate = fixedDate.addingTimeInterval(-86400 * 30)
    }

    
    func loadStartDate() async {}
    func loadMoreData() async {}
    func loadData() async {}
}
#endif
