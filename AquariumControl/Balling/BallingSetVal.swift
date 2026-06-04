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
import SharedAquariumControl

/// Represents a set value for a Balling dosing pump.
struct BallingSetVal: Codable, Identifiable {
    /// The unique identifier (pump ID).
    let id: Int
    /// The underlying Balling profile.
    var profile: BallingProfile

    /// Coding keys for encoding and decoding.
    enum CodingKeys: String, CodingKey {
        case pumpId = "pumpId"
        case dosingVolume = "dosingVolume"
        case label = "label"
    }

    /// Initializes a new Balling set value.
    /// - Parameters:
    ///   - pumpId: The ID of the dosing pump.
    ///   - volume: The dosing volume.
    ///   - label: The label for the dosing pump.
    init(pumpId: Int, volume: Double, label: String) {
        self.id = pumpId
        self.profile = BallingProfile(pumpId: Int32(pumpId), volume: volume, label: label)
    }

    /// Initializes a new Balling set value from a decoder.
    /// - Parameter decoder: The decoder to read data from.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // Decode Pump ID (safely)
        let id: Int = if let val = try? container.decode(Int.self, forKey: .pumpId) {
            val
        } else if let valStr = try? container.decode(String.self, forKey: .pumpId) {
            Int(valStr) ?? 0
        } else {
            0
        }
        self.id = id
        
        // Decode Volume (safely)
        let volume: Double = if let val = try? container.decode(Double.self, forKey: .dosingVolume) {
            val
        } else if let valStr = try? container.decode(String.self, forKey: .dosingVolume) {
            Double(valStr) ?? 0.0
        } else {
            0.0
        }
        
        let label = try container.decode(String.self, forKey: .label)
        
        self.profile = BallingProfile(pumpId: Int32(id), volume: volume, label: label)
    }
    
    /// Encodes the Balling set value to an encoder.
    /// - Parameter encoder: The encoder to write data to.
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        // Convert KMP Int32 back to Swift Int for standard JSON encoding
        try container.encode(Int(profile.pumpId), forKey: .pumpId)
        try container.encode(profile.volume, forKey: .dosingVolume)
        try container.encode(profile.label, forKey: .label)
    }
}
