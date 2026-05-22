//
//  FeedScheduleEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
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

struct FeedScheduleEntryContainer: Identifiable, Codable {
    var feedScheduleEntry: FeedScheduleEntry
    let dateFormatter = DateFormatter()

    // Computed property satisfies Identifiable without taking up memory
    // Combines the exact second with the profile ID (e.g., "1693051200.0-1")
    var id: String {
        "\(feedScheduleEntry.timestamp)-\(feedScheduleEntry.profileId)"
    }
    
    // Computed property satisfies HistoryEvent protocol without taking up memory
    var timestamp: Date {
        Date(timeIntervalSince1970: TimeInterval(feedScheduleEntry.timestamp) / 1000.0)
    }
    
    // Computed property for display
    var stringRepresentation: String {
        let timeString = self.dateFormatter.string(from: timestamp)
        
        var repeats = [String]()
        if feedScheduleEntry.isDaily { repeats.append("Daily") }
        let repeatString = repeats.isEmpty ? "Once" : repeats.joined(separator: ", ")
        
        return "\(timeString): \(self.feedScheduleEntry.profileName) [\(repeatString)]"
    }
    
    // Map JSON keys (camelCase from api.php)
    enum CodingKeys: String, CodingKey {
        case timestamp
        case profileId
        case profileName
        case isWeekly
        case isDaily
    }
    
    init(from decoder: Decoder) throws {
        self.dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        let container = try decoder.container(keyedBy: CodingKeys.self)
               
        // Handle ID (Int or String)
        let profileId = if let val = try? container.decode(Int.self, forKey: .profileId) {
            val
        } else if let valStr = try? container.decode(String.self, forKey: .profileId) {
            Int(valStr) ?? 0
        } else {
            0
        }
        
        // Handle Booleans (API might return Int 0/1 or String "0"/"1")
        func decodeBool(forKey key: CodingKeys) -> Bool {
            if let boolVal = try? container.decode(Bool.self, forKey: key) { return boolVal }
            if let intVal = try? container.decode(Int.self, forKey: key) { return intVal == 1 }
            if let strVal = try? container.decode(String.self, forKey: key) { return strVal == "1" }
            return false
        }
        
        let isDaily = decodeBool(forKey: .isDaily)
        
        // Handle Date
        let dateString = try container.decode(String.self, forKey: .timestamp)
        let timestampValue = if let date = DateFormatter.defaultDisplayFormatter.date(from: dateString) {
            date
        } else {
            Date()
        }
        
        // Decode profile name
        let profileName = try container.decode(String.self, forKey: .profileName)
        
        self.feedScheduleEntry = FeedScheduleEntry(
            timestamp: Int64(timestampValue.timeIntervalSince1970),
            profileId: Int32(profileId),
            profileName: profileName,
            isDaily: isDaily
        )
    }
    
    // Init for Preview/Mock
    init(timestamp: Date, profileName: String, profileId: Int, isDaily: Bool, isWeekly: Bool) {
        self.feedScheduleEntry = FeedScheduleEntry(
            timestamp: Int64(timestamp.timeIntervalSince1970),
            profileId: Int32(profileId),
            profileName: profileName,
            isDaily: isDaily
        )
    }
    
    // Custom encoder to extract values from the KMP profile back into JSON
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        // Convert KMP Int32 back to Swift Int for standard JSON encoding
        try container.encode(timestamp, forKey: .timestamp)
        try container.encode(feedScheduleEntry.profileId, forKey: .profileId)
        try container.encode(feedScheduleEntry.profileName, forKey: .profileName)
        try container.encode(feedScheduleEntry.isDaily, forKey: .isDaily)
    }
}
