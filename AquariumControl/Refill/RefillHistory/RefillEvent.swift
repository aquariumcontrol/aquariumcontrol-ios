//
//  RefillEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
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

struct RefillEvent: Codable, Identifiable, Equatable {
    let id: UUID
    let timestamp: Date
    let duration: Int
    let volume: Double
    // Note: 'errorCode' is available in API but not used in UI currently
    
    // Map JSON keys (camelCase from api.php)
    enum CodingKeys: String, CodingKey {
        case timestamp
        case duration
        case volume
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID()
        
        // Decode Volume
        if let val = try? container.decode(Double.self, forKey: .volume) {
            self.volume = val
        } else if let valStr = try? container.decode(String.self, forKey: .volume) {
            self.volume = Double(valStr) ?? 0.0
        } else {
            self.volume = 0.0
        }
        
        // Decode Duration
        if let val = try? container.decode(Int.self, forKey: .duration) {
            self.duration = val
        } else if let valStr = try? container.decode(String.self, forKey: .duration) {
            self.duration = Int(valStr) ?? 0
        } else {
            self.duration = 0
        }
        
        // Decode Date
        let dateString = try container.decode(String.self, forKey: .timestamp)
        if let date = DateFormatter.defaultDisplayFormatter.date(from: dateString) {
            self.timestamp = date
        } else {
            self.timestamp = Date()
        }
    }
    
    // Mock Init
    init(timestamp: Date, duration: Int, volume: Double) {
        self.id = UUID()
        self.timestamp = timestamp
        self.duration = duration
        self.volume = volume
    }
}
