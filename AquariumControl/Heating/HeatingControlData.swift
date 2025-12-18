//
//  HeatingControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

struct HeatingControlData: Codable {
    var heatingSwitchOnTemp: Double
    var heatingSwitchOffTemp: Double
    
    // Map JSON keys (camelCase from api.php)
    enum CodingKeys: String, CodingKey {
        case heatingSwitchOnTemp
        case heatingSwitchOffTemp
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Helper to safely decode Double or String -> Double
        func decodeDouble(forKey key: CodingKeys) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        self.heatingSwitchOnTemp = decodeDouble(forKey: .heatingSwitchOnTemp)
        self.heatingSwitchOffTemp = decodeDouble(forKey: .heatingSwitchOffTemp)
    }
    
    // Init for Mocks/Preview
    init(heatingSwitchOnTemp: Double, heatingSwitchOffTemp: Double) {
        self.heatingSwitchOnTemp = heatingSwitchOnTemp
        self.heatingSwitchOffTemp = heatingSwitchOffTemp
    }
}
