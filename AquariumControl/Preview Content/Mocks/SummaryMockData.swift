//
//  SummaryMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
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
@testable import AquariumControl

@Observable
class SummaryMockData: SummaryDataProvider {
    var tableData: SummaryDataContainer
        
    init(data: SummaryDataContainer = SummaryDataContainer()) {
        self.tableData = data
    }
    
    static var mock: SummaryMockData {
        // 1. Create a calendar and force it to UTC to prevent timezone shifts
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 0)! // UTC
        
        // 2. Define the fixed date components
        var components = DateComponents()
        components.year = 2025
        components.month = 12
        components.day = 31
        components.hour = 12
        components.minute = 0
        components.second = 0
        
        // 3. Generate the stable date
        let fixedDate = calendar.date(from: components) ?? Date()
        
        return SummaryMockData(data: SummaryDataContainer(
            timestamp: fixedDate,
            tempWater: 25.0,
            tempWaterFiltered: 25.1,
            pH: 7.0,
            pHFiltered: 7.1,
            conductivity: 50000,
            conductivityFiltered: 50001,
            tankLevelSwitch: "HIGH",
            surfaceVentilation: true,
            tempAmbient: 23.0,
            humidityAmbient: 70.0,
            heating: true
        ))
    }
    
    func loadData() async {
        // Previews should not perform async work
    }
}
#endif
