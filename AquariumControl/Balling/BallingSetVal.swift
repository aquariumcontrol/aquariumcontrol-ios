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
    
    // CodingKeys ensure we map correctly even if the API slightly differs
    enum CodingKeys: String, CodingKey {
        case pumpId
        case dosingVolume
        case label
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
        self.pumpId = try container.decode(Int.self, forKey: .pumpId)
        // Handle dosingVolume as Double (API sends it as float/double)
        self.dosingVolume = try container.decode(Double.self, forKey: .dosingVolume)
        self.label = try container.decode(String.self, forKey: .label)
    }
}
