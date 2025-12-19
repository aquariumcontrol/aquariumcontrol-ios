//
//  VentilationControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import Foundation

struct VentilationControlData: Codable {
    var ventilationSwitchOnTemperature: Double
    var ventilationSwitchOffTemperature: Double
       
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: VentilationApiParameter.self)
        
        // Helper to safely decode Double or String -> Double
        func decodeDouble(forKey key: VentilationApiParameter) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        self.ventilationSwitchOnTemperature = decodeDouble(forKey: .ventilationSwitchOnTemperature)
        self.ventilationSwitchOffTemperature = decodeDouble(forKey: .ventilationSwitchOffTemperature)
    }
    
    // Init for Mocks/Preview
    init(ventilationSwitchOnTemperature: Double, ventilationSwitchOffTemperature: Double) {
        self.ventilationSwitchOnTemperature = ventilationSwitchOnTemperature
        self.ventilationSwitchOffTemperature = ventilationSwitchOffTemperature
    }
}
