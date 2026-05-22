//
//  HeatingControlData.swift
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
import SharedAquariumControl

struct HeatingControlData: Codable {
    var heatingSetVals: HeatingSetVals
    
    // Map JSON keys (camelCase from api.php) to Swift properties
    enum CodingKeys: String, CodingKey {
        case heatingSwitchOffTemp
        case heatingSwitchOnTemp
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: HeatingApiParameter.self)
        
        // Helper to safely decode Double or String -> Double
        func decodeDouble(forKey key: HeatingApiParameter) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        self.heatingSetVals = HeatingSetVals(
            heatingSwitchOnTemp: decodeDouble(forKey: .heatingSwitchOnTemperature),
            heatingSwitchOffTemp: decodeDouble(forKey: .heatingSwitchOffTemperature)
        )
    }
    
    // Init for Mocks/Preview
    init(heatingSwitchOnTemperature: Double, heatingSwitchOffTemperature: Double) {
        self.heatingSetVals = HeatingSetVals(
            heatingSwitchOnTemp: heatingSwitchOnTemperature,
            heatingSwitchOffTemp: heatingSwitchOffTemperature
        )
    }
    
    // Custom encoder to extract values from the KMP profile back into JSON
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        // Convert KMP Int32 back to Swift Int for standard JSON encoding
        try container.encode(heatingSetVals.heatingSwitchOnTemp, forKey: .heatingSwitchOnTemp)
        try container.encode(heatingSetVals.heatingSwitchOffTemp, forKey: .heatingSwitchOffTemp)
    }
}
