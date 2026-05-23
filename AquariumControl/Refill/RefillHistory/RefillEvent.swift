//
//  RefillEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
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
    let dateFormatter = DateFormatter()

    // Computed property satisfies Identifiable without taking up memory
    var id: String {
        "\(event.timestamp)"
    }
    
    // Computed property satisfies HistoryEvent protocol without taking up memory
    var timestamp: Date {
        Date(timeIntervalSince1970: Double(event.timestamp) / 1000.0)
    }
    
    // Map JSON keys (camelCase from api.php)
    enum CodingKeys: String, CodingKey {
        case timestamp
        case duration
        case volume
    }
    
    init(from decoder: Decoder) throws {
        self.dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Decode Volume
        let volume = if let val = try? container.decode(Double.self, forKey: .volume) {
            val
        } else if let valStr = try? container.decode(String.self, forKey: .volume) {
            Double(valStr) ?? 0.0
        } else {
            0.0
        }
        
        // Decode Duration
        let duration = if let val = try? container.decode(Int.self, forKey: .duration) {
            val
        } else if let valStr = try? container.decode(String.self, forKey: .duration) {
            Int(valStr) ?? 0
        } else {
            0
        }
        
        // Decode Date
        let dateString = (try? container.decode(String.self, forKey: .timestamp)) ?? ""
        let timestampMs = Int64((DateFormatter.defaultDisplayFormatter.date(from: dateString) ?? Date()).timeIntervalSince1970 * 1000)
        
        event = RefillHistoryLogEntry(timestamp: timestampMs, duration: Double(duration), volume: volume)
    }
    
    // Preview Init
    init(timestamp: Date, duration: Int, volume: Double) {
        self.dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        
        event = RefillHistoryLogEntry(timestamp: timestampMs, duration: Double(duration), volume: volume)
    }
    
    // Custom encoder to extract values from the KMP profile back into JSON
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        // Convert KMP Int32 back to Swift Int for standard JSON encoding
        try container.encode(DateFormatter.defaultDisplayFormatter.string(from: timestamp), forKey: .timestamp)
        try container.encode(event.duration, forKey: .duration)
        try container.encode(event.volume, forKey: .volume)
    }
}
