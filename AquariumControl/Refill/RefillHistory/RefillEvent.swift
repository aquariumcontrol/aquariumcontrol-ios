//
//  RefillEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
//

import Foundation

struct RefillEvent: Codable, Identifiable {
    let id: UUID
    let timestamp: Date
    let duration: Int
    let volume: Double
    // Note: 'errorCode' is available in API but not used in UI currently
    
    // Map JSON keys (camelCase from api.php)
    enum CodingKeys: String, CodingKey {
        case timestamp
        case duration
        case volume
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID()
        
        // Decode Volume
        if let val = try? container.decode(Double.self, forKey: .volume) {
            self.volume = val
        } else if let valStr = try? container.decode(String.self, forKey: .volume) {
            self.volume = Double(valStr) ?? 0.0
        } else {
            self.volume = 0.0
        }
        
        // Decode Duration
        if let val = try? container.decode(Int.self, forKey: .duration) {
            self.duration = val
        } else if let valStr = try? container.decode(String.self, forKey: .duration) {
            self.duration = Int(valStr) ?? 0
        } else {
            self.duration = 0
        }
        
        // Decode Date
        let dateString = try container.decode(String.self, forKey: .timestamp)
        if let date = DateFormatter.defaultDisplayFormatter.date(from: dateString) {
            self.timestamp = date
        } else {
            self.timestamp = Date()
        }
    }
    
    // Mock Init
    init(timestamp: Date, duration: Int, volume: Double) {
        self.id = UUID()
        self.timestamp = timestamp
        self.duration = duration
        self.volume = volume
    }
}
