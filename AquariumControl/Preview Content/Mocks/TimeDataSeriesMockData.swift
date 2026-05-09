//
//  TimeDataSeriesMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 12.10.23.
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
#if DEBUG
import Foundation
import Observation

@Observable
@MainActor
class TimeDataSeriesMockData: TimeDataSeriesDataProvider {
    // MARK: - Protocol Conformance
    var displayData: TimeDataSeries
    
    private let dateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return df
    }()
    
    init() {
        // Initialize with empty data container
        self.displayData = TimeDataSeries()
        
        // Pre-populate mock data for previews
        self.generateMockData()
    }
    
    /// Conformance to TimeDataSeriesDataProvider protocol
    func loadData() async {
        generateMockData()
    }
    
    private func generateMockData() {
        var rawSamples = [TimeDataSeriesRawSample]()
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)! // UTC
        
        var components = DateComponents()
        components.year = 2025
        components.month = 12
        components.day = 31
        components.hour = 12
        
        let fixedTime = calendar.date(from: components) ?? Date()
        
        // Generate 24 mock samples (one per hour)
        for i in 0..<24 {
            // Calculate timestamps backwards from the fixed reference
            let timestamp = calendar.date(byAdding: .hour, value: -i, to: fixedTime) ?? fixedTime
            
            // Deterministic "Randomness" using sine waves and index modulo
            // 'Double(i)' to ensure the value depends only on the loop index
            let wave = sin(Double(i) * 0.5)
            
            let sample = TimeDataSeriesRawSample(
                timestamp: timestamp,
                // Oscillates predictably between 24.5 and 25.5
                temperature: 25.0 + (wave * 0.5),
                temperatureFiltered: 25.1,
                // Oscillates predictably between 8.1 and 8.3
                pH: 8.2 + (wave * 0.1),
                pHFiltered: 8.2,
                // Oscillates predictably between 49900 and 50100
                conductivity: 50000.0 + (wave * 100.0),
                conductivityFiltered: 50000.0,
                // Digital signals use modulo for fixed ON/OFF patterns
                refillInProgress: i % 6 == 0 ? 1 : 0,
                tankLevelSwitchPosition: 1,
                tankLevelSwitchInvalid: 0,
                tankLevelSwitchPositionStabilized: 1,
                surfaceVentilation: 0,
                temperatureAmbient: 22.0,
                humidityAmbient: 45.0,
                // Heater toggles every 2 hours
                heater: i % 2 == 0 ? 1 : 0
            )
            rawSamples.append(sample)
        }
        
        // Use the existing TimeDataSeries logic to process raw samples into chart points
        self.displayData = TimeDataSeries(rawSamples: rawSamples)
    }
}
#endif
