//
//  BallingSetVal.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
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
