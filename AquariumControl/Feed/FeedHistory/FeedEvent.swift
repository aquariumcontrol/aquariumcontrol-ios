//
//  FeedEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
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

struct FeedEvent: Codable, HistoryEvent {
    var event: FeedHistoryLogEntry
    let dateFormatter = DateFormatter()

    // Computed property satisfies Identifiable without taking up memory
    // Combines the exact second with the profile ID (e.g., "1693051200.0-1")
    var id: String {
        "\(event.timestamp)-\(event.idx)"
    }
    
    // Computed property satisfies HistoryEvent protocol without taking up memory
    var timestamp: Date {
        Date(timeIntervalSince1970: Double(event.timestamp) / 1000.0)
    }
    
    // Map JSON keys (camelCase from api.php) to Swift properties
    enum CodingKeys: String, CodingKey {
        case timestamp
        case profileName
        case feederOnTime
        case profileId
    }
    
    init(from decoder: Decoder) throws {
        self.dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // 1. Decode basic types (handling String/Int mismatches safely)
        let profileName = try container.decode(String.self, forKey: .profileName)
        
        let profileId = if let val = try? container.decode(Int.self, forKey: .profileId) {
            val
        } else if let valStr = try? container.decode(String.self, forKey: .profileId) {
            Int(valStr) ?? 0
        } else {
            0
        }
        
        let feederOnTime = if let val = try? container.decode(Double.self, forKey: .feederOnTime) {
            val
        } else if let valStr = try? container.decode(String.self, forKey: .feederOnTime) {
            Double(valStr) ?? 0.0
        } else {
            0.0
        }
        
        // Decode Date
        let dateString = (try? container.decode(String.self, forKey: .timestamp)) ?? ""
        let timestampMs = Int64((DateFormatter.defaultDisplayFormatter.date(from: dateString) ?? Date()).timeIntervalSince1970 * 1000)
        
        event = FeedHistoryLogEntry(timestamp: timestampMs, feederOnTime: feederOnTime, profileName: profileName, idx: Int32(profileId))
    }
    
    // Preview/Mock Init
    init(timestamp: Date, profileName: String, feederOnTime: Double, profileId: Int) {
        self.dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        let timestampMs = Int64(timestamp.timeIntervalSince1970 * 1000)
        
        event = FeedHistoryLogEntry(timestamp: timestampMs, feederOnTime: feederOnTime, profileName: profileName, idx: Int32(profileId))
    }
    
    // Custom encoder to extract values from the KMP profile back into JSON
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        // Convert KMP Int32 back to Swift Int for standard JSON encoding
        try container.encode(DateFormatter.defaultDisplayFormatter.string(from: timestamp), forKey: .timestamp)
        try container.encode(event.profileName, forKey: .profileName)
        try container.encode(event.feederOnTime, forKey: .feederOnTime)
        try container.encode(event.idx, forKey: .profileId)
    }
}
