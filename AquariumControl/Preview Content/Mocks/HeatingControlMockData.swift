//
//  HeatingControlMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//
//  Mock data for preview/test cases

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
@testable import AquariumControl

@Observable
@MainActor
class HeatingControlMockData: HeatingControlDataProvider {
    // MARK: - Protocol Conformance
    var heatingSwitchOnTemperature: Double = 24.0
    var heatingSwitchOffTemperature: Double = 25.5
    var heatingControlData: [HeatingControlData] = []
    
    init() {
        // Initialize with default mock content for Previews
        let initialData = HeatingControlData(
            heatingSwitchOnTemperature: heatingSwitchOnTemperature,
            heatingSwitchOffTemperature: heatingSwitchOffTemperature
        )
        self.heatingControlData = [initialData]
    }
    
    /// Simulates the async loading of data from the API
    func loadData() async {
        // Mocking a slight delay to simulate network activity
        try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        
        // Ensure data is populated if it was cleared
        if heatingControlData.isEmpty {
            let mockEntry = HeatingControlData(
                heatingSwitchOnTemperature: heatingSwitchOnTemperature,
                heatingSwitchOffTemperature: heatingSwitchOffTemperature
            )
            self.heatingControlData = [mockEntry]
        }
    }
}
#endif
