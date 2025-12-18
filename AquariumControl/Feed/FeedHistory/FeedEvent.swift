//
//  FeedEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import Foundation

struct FeedEvent: Codable, Identifiable {
    let id: UUID
    let timestamp: Date
    let profileName: String
    let feederOnTime: Double
    let profileId: Int
    
    // Map JSON keys (camelCase from api.php) to Swift properties
    enum CodingKeys: String, CodingKey {
        case timestamp
        case profileName
        case feederOnTime
        case profileId
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID()
        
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
        self.id = UUID()
        self.timestamp = timestamp
        self.profileName = profileName
        self.feederOnTime = feederOnTime
        self.profileId = profileId
    }
}
