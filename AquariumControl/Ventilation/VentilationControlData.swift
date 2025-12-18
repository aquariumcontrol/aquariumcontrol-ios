//
//  VentilationControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import Foundation

struct VentilationControlData: Codable {
    var ventilationSwitchOnTemp: Double
    var ventilationSwitchOffTemp: Double
    
    // Map JSON keys (camelCase from api.php)
    enum CodingKeys: String, CodingKey {
        case ventilationSwitchOnTemp
        case ventilationSwitchOffTemp
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Helper to safely decode Double or String -> Double
        func decodeDouble(forKey key: CodingKeys) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        self.ventilationSwitchOnTemp = decodeDouble(forKey: .ventilationSwitchOnTemp)
        self.ventilationSwitchOffTemp = decodeDouble(forKey: .ventilationSwitchOffTemp)
    }
    
    // Init for Mocks/Preview
    init(ventilationSwitchOnTemp: Double, ventilationSwitchOffTemp: Double) {
        self.ventilationSwitchOnTemp = ventilationSwitchOnTemp
        self.ventilationSwitchOffTemp = ventilationSwitchOffTemp
    }
}
