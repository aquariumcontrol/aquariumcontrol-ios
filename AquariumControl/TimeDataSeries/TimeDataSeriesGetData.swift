//
//  TimeDataSeriesGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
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
import Observation

@Observable
@MainActor
class TimeDataSeriesGetData: TimeDataSeriesDataProvider {
    var displayData: TimeDataSeries
    
    private let serverProfile: SharedAquariumControl.ControllerProfile?
    
    init(serverProfile: SharedAquariumControl.ControllerProfile?) {
        self.serverProfile = serverProfile
        self.displayData = TimeDataSeries()
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
                      
        do {
            // Fetch Raw Data
            // Note: subPage is "getDataStartStop.php". The previous code put params in URL,
            // but our new GetData supports a 'parameters' dictionary.
            let rawData = try await GetData().decodedAsync(
                [TimeDataSeriesRawSample].self,
                serverProfile: serverProfile,
                action: "load_time_data",
            )
            
            // Process into Charts
            self.displayData = TimeDataSeries(rawSamples: rawData)
            
        } catch {
            print("TimeDataSeriesGetData: Error loading data: \(error)")
        }
    }
}
