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
import SharedAquariumControl

struct HeatingDailyStatsData: Codable, Identifiable {
    let id = UUID()
    var entry: HeatingStatsEntry

    var date: Date {
        Date(timeIntervalSince1970: Double(entry.timestamp) / 1000.0)
    }
    var energy: Double { entry.energy }
    var ambientTempAverage: Double { entry.ambientTemperatureAverage }
    var waterTempAverage: Double { entry.waterTemperatureAverage }
    var heatingControlRuntime: Int { Int(entry.heatingControlRuntime) }
    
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
        let dateString = (try? container.decode(String.self, forKey: .date)) ?? ""
        let timestampMs = Int64((DateFormatter.defaultDisplayFormatter.date(from: dateString) ?? Date()).timeIntervalSince1970 * 1000)
        
        // 2. Decode Doubles (Handle String/Double mismatch safely)
        func decodeDouble(_ key: CodingKeys) -> Double {
            if let val = try? container.decode(Double.self, forKey: key) { return val }
            if let str = try? container.decode(String.self, forKey: key) { return Double(str) ?? 0.0 }
            return 0.0
        }
        
        let energy = decodeDouble(.energy)
        let ambientTempAverage = decodeDouble(.ambientTempAverage)
        let waterTempAverage = decodeDouble(.waterTempAverage)
        
        let heatingControlRuntime = if let val = try? container.decode(Int.self, forKey: .heatingControlRuntime) {
            val
        } else if let str = try? container.decode(String.self, forKey: .heatingControlRuntime) {
            Int(str) ?? 0
        } else {
            0
        }
        self.entry = HeatingStatsEntry(
            timestamp: timestampMs,
            energy: energy,
            ambientTemperatureAverage: ambientTempAverage,
            waterTemperatureAverage: waterTempAverage,
            heatingControlRuntime: Int32(heatingControlRuntime)
        )
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(DateFormatter.defaultDisplayFormatter.string(from: date), forKey: .date)
        try container.encode(entry.energy, forKey: .energy)
        try container.encode(entry.ambientTemperatureAverage, forKey: .ambientTempAverage)
        try container.encode(entry.waterTemperatureAverage, forKey: .waterTempAverage)
        try container.encode(Int(entry.heatingControlRuntime), forKey: .heatingControlRuntime)
    }
    
    // Mock Init
    init(date: Date, energy: Double, ambient: Double, water: Double) {
        let timestampMs = Int64(date.timeIntervalSince1970 * 1000)
        self.entry = HeatingStatsEntry(
            timestamp: timestampMs,
            energy: energy,
            ambientTemperatureAverage: ambient,
            waterTemperatureAverage: water,
            heatingControlRuntime: 0
        )
    }
}
