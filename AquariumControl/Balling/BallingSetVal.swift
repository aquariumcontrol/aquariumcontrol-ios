//
//  BallingSetVal.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

struct BallingSetVal: Codable, Identifiable {
    let id: UUID
    let pumpId: Int
    var dosingVolume: Double
    let label: String
    
    enum CodingKeys: String, CodingKey {
        case pumpId = "pumpId"
        case dosingVolume = "dosingVolume"
        case label = "label"
    }

    // Standard initializer
    init(pumpId: Int, dosingVolume: Double, label: String) {
        self.id = UUID()
        self.pumpId = pumpId
        self.dosingVolume = dosingVolume
        self.label = label
    }

    // Custom decoder to handle the absence of UUID in the JSON response
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID() // Generate local ID for SwiftUI lists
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
        self.label = try container.decode(String.self, forKey: .label)
    }
}
