//
//  FeedProfileDataSample.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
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

/// Represents a single data sample for the feed profile chart.
struct FeedProfileDisplayDataSample: Identifiable {
    /// Unique identifier for the sample.
    let id = UUID()
    /// The timestamp for the sample.
    let timestamp: Date
    
    /// Y-value for the skimmer in the chart.
    let skimmerYVal: Int
    /// Y-value for main pump 1 in the chart.
    let mainPump1YVal: Int
    /// Y-value for main pump 2 in the chart.
    let mainPump2YVal: Int
    /// Y-value for auxiliary pump 1 in the chart.
    let auxPump1YVal: Int
    /// Y-value for auxiliary pump 2 in the chart.
    let auxPump2YVal: Int
    /// Y-value for the feeder in the chart.
    let feederYVal: Int
    
    /// Initializes a new display data sample.
    /// - Parameters:
    ///   - date: The timestamp for the sample.
    ///   - skimmer: Whether the skimmer is active.
    ///   - mp1: Whether main pump 1 is active.
    ///   - mp2: Whether main pump 2 is active.
    ///   - ap1: Whether auxiliary pump 1 is active.
    ///   - ap2: Whether auxiliary pump 2 is active.
    ///   - feeder: Whether the feeder is active.
    init(date: Date, skimmer: Bool, mp1: Bool, mp2: Bool, ap1: Bool, ap2: Bool, feeder: Bool) {
        self.timestamp = date
        // Base offsets + 1 if active (matches original logic)
        self.skimmerYVal   = 0 + (skimmer ? 1 : 0)
        self.mainPump1YVal = 2 + (mp1 ? 1 : 0)
        self.mainPump2YVal = 4 + (mp2 ? 1 : 0)
        self.auxPump1YVal  = 6 + (ap1 ? 1 : 0)
        self.auxPump2YVal  = 8 + (ap2 ? 1 : 0)
        self.feederYVal    = 10 + (feeder ? 1 : 0)
    }
}
