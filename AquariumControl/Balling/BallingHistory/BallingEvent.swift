//
//  BallingEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

struct BallingEvent: Codable, Identifiable {
    let id: UUID
    let timestamp: Date
    let pumpId: Int
    let dosingVolume: Double
    let label: String
    
    // Map JSON keys (camelCase from api.php)
    enum CodingKeys: String, CodingKey {
        case timestamp
        case pumpId
        case dosingVolume
        case label
    }
    
    // Custom decoding to safely handle String/Number mismatches from PHP
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID()
        
        // Decode Label
        self.label = try container.decode(String.self, forKey: .label)
        
        // Decode Pump ID (safely)
        if let val = try? container.decode(Int.self, forKey: .pumpId) {
            self.pumpId = val
        } else if let valStr = try? container.decode(String.self, forKey: .pumpId) {
            self.pumpId = Int(valStr) ?? 0
        } else {
            self.pumpId = 0
        }
        
        // Decode Volume (safely)
        if let val = try? container.decode(Double.self, forKey: .dosingVolume) {
            self.dosingVolume = val
        } else if let valStr = try? container.decode(String.self, forKey: .dosingVolume) {
            self.dosingVolume = Double(valStr) ?? 0.0
        } else {
            self.dosingVolume = 0.0
        }
        
        // Decode Date
        let dateString = try container.decode(String.self, forKey: .timestamp)
        if let date = DateFormatter.defaultDisplayFormatter.date(from: dateString) {
            self.timestamp = date
        } else {
            self.timestamp = Date()
        }
    }
    
    // Preview Init
    init(timestamp: Date, pumpId: Int, dosingVolume: Double, label: String) {
        self.id = UUID()
        self.timestamp = timestamp
        self.pumpId = pumpId
        self.dosingVolume = dosingVolume
        self.label = label
    }
}
