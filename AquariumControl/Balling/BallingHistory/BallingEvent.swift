//
//  BallingEvent.swift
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

/// Represents a Balling dosing event, conforming to `Codable` and `HistoryEvent`.
struct BallingEvent: Codable, HistoryEvent {   
    /// The underlying Balling history log entry.
    var event: BallingHistoryLogEntry

    /// A unique identifier for the event.
    var id: String {
        "\(event.timestamp)-\(event.pumpId)"
    }

    /// The timestamp of the event as a `Date`.
    var timestamp: Date {
        Date(timeIntervalSince1970: Double(event.timestamp) / 1000.0)
    }

    /// Coding keys for encoding and decoding.
    enum CodingKeys: String, CodingKey {
        case timestamp, pumpId, dosingVolume, label
    }
    
    /// Initializes a new `BallingEvent` from a decoder.
    /// - Parameter decoder: The decoder to read data from.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let label = try container.decode(String.self, forKey: .label)
        let pumpId = try container.decode(Int.self, forKey: .pumpId)
        let dosingVolume = try container.decode(Double.self, forKey: .dosingVolume)
        let dateString = try container.decode(String.self, forKey: .timestamp)
        let timestampMs = Int64((DateFormatter.defaultDisplayFormatter.date(from: dateString) ?? Date()).timeIntervalSince1970 * 1000)
               
        event = BallingHistoryLogEntry(timestamp: timestampMs, pumpId: Int32(pumpId), volume: dosingVolume, label: label)
    }
    
    /// Initializes a new `BallingEvent` with the specified parameters.
    /// - Parameters:
    ///   - timestamp: The date and time of the event.
    ///   - pumpId: The ID of the dosing pump.
    ///   - dosingVolume: The volume of liquid dosed.
    ///   - label: The label for the event.
    init(timestamp: Date, pumpId: Int, dosingVolume: Double, label: String) {
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        event = BallingHistoryLogEntry(timestamp: timestampMs, pumpId: Int32(pumpId), volume: dosingVolume, label: label)
    }
    
    /// Encodes the `BallingEvent` to an encoder.
    /// - Parameter encoder: The encoder to write data to.
    func encode(to encoder: Encoder) throws {
        // Dummy for protocol
    }
}

#if DEBUG
import Observation

/// A mock data provider for Balling history events used during development and testing.
@MainActor
@Observable
class BallingHistoryMockData: HistoryDataProvider {
    /// The type of event provided by this mock data provider.
    typealias Event = BallingEvent
    /// The list of mock Balling history events.
    var historyData: [BallingEvent] = []
    /// The start date for the mock history data.
    var historyStartDate: Date?
    /// State indicating if history data is being fetched.
    var isFetching: Bool = false

    /// Initializes a new instance of `BallingHistoryMockData` with default mock events.
    init() {
        // Timezone-independent definition using the project's default UTC formatter
        let fixedDate = DateFormatter.defaultDisplayFormatter.date(from: "2024-01-01 12:00:00") ?? Date()
        
        self.historyData = [
            BallingEvent(timestamp: fixedDate, pumpId: 1, dosingVolume: 10.0, label: "KH"),
            BallingEvent(timestamp: fixedDate.addingTimeInterval(-3600), pumpId: 2, dosingVolume: 5.0, label: "Ca")
        ]
        self.historyStartDate = fixedDate.addingTimeInterval(-86400 * 30)
    }

    /// A mock implementation of `loadStartDate`.
    func loadStartDate() async {}
    /// A mock implementation of `loadMoreData`.
    func loadMoreData() async {}
    /// A mock implementation of `loadData`.
    func loadData() async {}
}
#endif
