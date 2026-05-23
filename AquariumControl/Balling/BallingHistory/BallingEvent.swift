//
//  BallingEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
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

struct BallingEvent: Codable, HistoryEvent {   
    var event: BallingHistoryLogEntry
    let dateFormatter = DateFormatter()

    // Computed property satisfies Identifiable without taking up memory
    // Combines the exact second with the pump ID (e.g., "1693051200.0-1")
    var id: String {
        "\(event.timestamp)-\(event.pumpId)"
    }

    // Computed property satisfies HistoryEvent protocol without taking up memory
    var timestamp: Date {
        Date(timeIntervalSince1970: Double(event.timestamp) / 1000.0)
    }

    // Map JSON keys (camelCase from api.php)
    enum CodingKeys: String, CodingKey {
        case timestamp
        case pumpId
        case dosingVolume
        case label
    }
    
    // Custom decoding to safely handle String/Number mismatches from PHP
    init(from decoder: Decoder) throws {
        self.dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Decode Label
        let label = try container.decode(String.self, forKey: .label)
        
        // Decode Pump ID (safely)
        let pumpId = if let val = try? container.decode(Int.self, forKey: .pumpId) {
            val
        } else if let valStr = try? container.decode(String.self, forKey: .pumpId) {
            Int(valStr) ?? 0
        } else {
            0
        }
        
        // Decode Volume (safely)
        let dosingVolume = if let val = try? container.decode(Double.self, forKey: .dosingVolume) {
            val
        } else if let valStr = try? container.decode(String.self, forKey: .dosingVolume) {
            Double(valStr) ?? 0.0
        } else {
            0.0
        }
        
        // Decode Date
        let dateString = (try? container.decode(String.self, forKey: .timestamp)) ?? ""
        let timestampMs = Int64((DateFormatter.defaultDisplayFormatter.date(from: dateString) ?? Date()).timeIntervalSince1970 * 1000)
               
        event = BallingHistoryLogEntry(timestamp: timestampMs, pumpId: Int32(pumpId), volume: dosingVolume, label: label)
    }
    
    // Preview Init
    init(timestamp: Date, pumpId: Int, dosingVolume: Double, label: String) {
        self.dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        
        event = BallingHistoryLogEntry(timestamp: timestampMs, pumpId: Int32(pumpId), volume: dosingVolume, label: label)
    }
    
    // Custom encoder to extract values from the KMP profile back into JSON
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        // Convert KMP Int32 back to Swift Int for standard JSON encoding
        try container.encode(DateFormatter.defaultDisplayFormatter.string(from: timestamp), forKey: .timestamp)
        try container.encode(Int(event.pumpId), forKey: .pumpId)
        try container.encode(event.volume, forKey: .dosingVolume)
        try container.encode(event.label, forKey: .label)
    }
}
