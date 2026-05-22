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

struct FeedEvent: Codable, HistoryEvent {
    let timestamp: Date
    let profileName: String
    let feederOnTime: Double
    let profileId: Int
    
    // Computed property satisfies Identifiable without taking up memory
    // Combines the exact second with the profile ID (e.g., "1693051200.0-1")
    var id: String {
        "\(timestamp.timeIntervalSince1970)-\(profileId)"
    }

    // Map JSON keys (camelCase from api.php) to Swift properties
    enum CodingKeys: String, CodingKey {
        case timestamp
        case profileName
        case feederOnTime
        case profileId
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // 1. Decode basic types (handling String/Int mismatches safely)
        self.profileName = try container.decode(String.self, forKey: .profileName)
        
        if let val = try? container.decode(Int.self, forKey: .profileId) {
            self.profileId = val
        } else if let valStr = try? container.decode(String.self, forKey: .profileId) {
            self.profileId = Int(valStr) ?? 0
        } else {
            self.profileId = 0
        }
        
        if let val = try? container.decode(Double.self, forKey: .feederOnTime) {
            self.feederOnTime = val
        } else if let valStr = try? container.decode(String.self, forKey: .feederOnTime) {
            self.feederOnTime = Double(valStr) ?? 0.0
        } else {
            self.feederOnTime = 0.0
        }
        
        // 2. Decode Date
        // Helper formatter for MySQL Date strings
        let dateString = try container.decode(String.self, forKey: .timestamp)
        if let date = DateFormatter.defaultDisplayFormatter.date(from: dateString) {
            self.timestamp = date
        } else {
            self.timestamp = Date()
        }
    }
    
    // Preview/Mock Init
    init(timestamp: Date, profileName: String, feederOnTime: Double, profileId: Int) {
        self.timestamp = timestamp
        self.profileName = profileName
        self.feederOnTime = feederOnTime
        self.profileId = profileId
    }
}
