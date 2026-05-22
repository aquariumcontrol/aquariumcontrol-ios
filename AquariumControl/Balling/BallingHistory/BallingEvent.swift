//
//  BallingEvent.swift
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

struct BallingEvent: Codable, HistoryEvent {
    let timestamp: Date
    let pumpId: Int
    let dosingVolume: Double
    let label: String

    // Computed property satisfies Identifiable without taking up memory
    // Combines the exact second with the pump ID (e.g., "1693051200.0-1")
    var id: String {
        "\(timestamp.timeIntervalSince1970)-\(pumpId)"
    }
    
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
        self.timestamp = timestamp
        self.pumpId = pumpId
        self.dosingVolume = dosingVolume
        self.label = label
    }
}
