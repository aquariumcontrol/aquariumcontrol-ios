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

import Foundation

@MainActor
class TimeDataSeriesMockData: ObservableObject, TimeDataSeriesDataProvider {
    // MARK: - Protocol Conformance
    @Published var displayData: TimeDataSeries
    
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
        // Mocking a slight delay to simulate network latency
        try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        generateMockData()
    }
    
    private func generateMockData() {
        var rawSamples = [TimeDataSeriesRawSample]()
        let now = Date()
        
        // Generate 24 mock samples (one per hour)
        for i in 0..<24 {
            let timestamp = Calendar.current.date(byAdding: .hour, value: -i, to: now) ?? now
            
            // Create raw samples that mimic the API output
            let sample = TimeDataSeriesRawSample(
                timestamp: timestamp,
                temperature: 25.0 + Double.random(in: -0.5...0.5),
                temperatureFiltered: 25.1,
                pH: 8.2 + Double.random(in: -0.1...0.1),
                pHFiltered: 8.2,
                conductivity: 50000.0 + Double.random(in: -100...100),
                conductivityFiltered: 50000.0,
                refillInProgress: Int.random(in: 0...1),
                tankLevelSwitchPosition: 1,
                tankLevelSwitchInvalid: 0,
                tankLevelSwitchPositionStabilized: 1,
                surfaceVentilation: 0,
                temperatureAmbient: 22.0,
                humidityAmbient: 45.0,
                heater: Int.random(in: 0...1)
            )
            rawSamples.append(sample)
        }
        
        // Use the existing TimeDataSeries logic to process raw samples into chart points
        self.displayData = TimeDataSeries(rawSamples: rawSamples)
    }
}
