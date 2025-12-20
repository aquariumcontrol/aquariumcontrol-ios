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

struct FeedScheduleEntry: Identifiable, Codable {
    let id: UUID
    let timestamp: Date
    let profileId: Int
    let profileName: String
    let isWeekly: Bool
    let isDaily: Bool
    
    // Computed property for display
    var stringRepresentation: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        let timeString = formatter.string(from: timestamp)
        
        var repeats = [String]()
        if isDaily { repeats.append("Daily") }
        if isWeekly { repeats.append("Weekly") }
        let repeatString = repeats.isEmpty ? "Once" : repeats.joined(separator: ", ")
        
        return "\(timeString): \(profileName) [\(repeatString)]"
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
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID() // Generate local ID for SwiftUI
        
        self.profileName = try container.decode(String.self, forKey: .profileName)
        
        // Handle ID (Int or String)
        if let val = try? container.decode(Int.self, forKey: .profileId) {
            self.profileId = val
        } else if let valStr = try? container.decode(String.self, forKey: .profileId) {
            self.profileId = Int(valStr) ?? 0
        } else {
            self.profileId = 0
        }
        
        // Handle Booleans (API might return Int 0/1 or String "0"/"1")
        func decodeBool(forKey key: CodingKeys) -> Bool {
            if let boolVal = try? container.decode(Bool.self, forKey: key) { return boolVal }
            if let intVal = try? container.decode(Int.self, forKey: key) { return intVal == 1 }
            if let strVal = try? container.decode(String.self, forKey: key) { return strVal == "1" }
            return false
        }
        
        self.isWeekly = decodeBool(forKey: .isWeekly)
        self.isDaily = decodeBool(forKey: .isDaily)
        
        // Handle Date
        let dateString = try container.decode(String.self, forKey: .timestamp)
        if let date = DateFormatter.defaultDisplayFormatter.date(from: dateString) {
            self.timestamp = date
        } else {
            self.timestamp = Date()
        }
    }
    
    // Init for Preview/Mock
    init(timestamp: Date, profileName: String, profileId: Int, isDaily: Bool, isWeekly: Bool) {
        self.id = UUID()
        self.timestamp = timestamp
        self.profileName = profileName
        self.profileId = profileId
        self.isDaily = isDaily
        self.isWeekly = isWeekly
    }
}
