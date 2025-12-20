//
//  HeatingDailyStatsData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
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

struct HeatingDailyStatsData: Codable, Identifiable {
    let id = UUID()
    let date: Date
    let energy: Double
    let ambientTempAverage: Double
    let waterTempAverage: Double
    let heatingControlRuntime: Int
    
    // Map camelCase keys from api.php output
    enum CodingKeys: String, CodingKey {
        case date
        case energy
        case ambientTempAverage
        case waterTempAverage
        case heatingControlRuntime
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        // 1. Decode Date (YYYY-MM-DD)
        let dateString = try container.decode(String.self, forKey: .date)
        if let parsedDate = DateFormatter.defaultDisplayFormatter.date(from: dateString) {
            self.date = parsedDate
        } else {
            self.date = Date()
        }
        
        // 2. Decode Doubles (Handle String/Double mismatch safely)
        func decodeDouble(_ key: CodingKeys) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        self.energy = decodeDouble(.energy)
        self.ambientTempAverage = decodeDouble(.ambientTempAverage)
        self.waterTempAverage = decodeDouble(.waterTempAverage)
        
        // 3. Decode Int
        if let val = try? container.decode(Int.self, forKey: .heatingControlRuntime) {
            self.heatingControlRuntime = val
        } else if let str = try? container.decode(String.self, forKey: .heatingControlRuntime) {
            self.heatingControlRuntime = Int(str) ?? 0
        } else {
            self.heatingControlRuntime = 0
        }
    }
    
    // Mock Init
    init(date: Date, energy: Double, ambient: Double, water: Double) {
        self.date = date
        self.energy = energy
        self.ambientTempAverage = ambient
        self.waterTempAverage = water
        self.heatingControlRuntime = 0
    }
}
