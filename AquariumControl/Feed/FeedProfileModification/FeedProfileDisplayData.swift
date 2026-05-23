//
//  FeedProfileDisplayData.swift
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
import Observation

@Observable
class FeedProfileDisplayData {
    var timeSampleData: [FeedProfileDisplayDataSample] = []
    let profileName: String
    
    // Cache formatter
    private static let referenceDateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "MM/dd/YYYY HH:mm:ss"
        return df
    }()
    
    // Reference date 01/01/2000
    private let referenceDate: Date
    
    init(feedProfile: FeedProfileContainer) {
        self.profileName = feedProfile.profileName
        self.referenceDate = Self.referenceDateFormatter.date(from: "01/01/2000 0:00:00") ?? Date()
        update(feedProfile: feedProfile)
    }
    
    func update(feedProfile: FeedProfileContainer) {
        var samples: [FeedProfileDisplayDataSample] = []
        var cumulatedSeconds: Double = 0.0
        
        for phase in feedProfile.phases {
            // Helper to append a point
            func addPoint(duration: Double, skimmer: Bool, mp1: Bool, mp2: Bool, ap1: Bool, ap2: Bool, feeder: Bool) {
                if duration > 0 {
                    let point = FeedProfileDisplayDataSample(
                        date: referenceDate.addingTimeInterval(cumulatedSeconds),
                        skimmer: skimmer, mp1: mp1, mp2: mp2, ap1: ap1, ap2: ap2, feeder: feeder
                    )
                    // Add twice to create "step" line chart effect (start of interval -> end of interval)
                    samples.append(point)
                    cumulatedSeconds += Double(duration)
                    
                    let endPoint = FeedProfileDisplayDataSample(
                        date: referenceDate.addingTimeInterval(cumulatedSeconds),
                        skimmer: skimmer, mp1: mp1, mp2: mp2, ap1: ap1, ap2: ap2, feeder: feeder
                    )
                    samples.append(endPoint)
                }
            }
            
            // 1. Pause Phase (Feeder is OFF)
            addPoint(duration: phase.pauseDuration,
                     skimmer: phase.pauseSkimmer,
                     mp1: phase.pauseMainPump1, mp2: phase.pauseMainPump2,
                     ap1: phase.pauseAuxPump1, ap2: phase.pauseAuxPump2,
                     feeder: false)
            
            // 2. Feed Phase (Feeder is ON)
            addPoint(duration: phase.feedDuration,
                     skimmer: phase.feedSkimmer,
                     mp1: phase.feedMainPump1, mp2: phase.feedMainPump2,
                     ap1: phase.feedAuxPump1, ap2: phase.feedAuxPump2,
                     feeder: true)
        }
        
        self.timeSampleData = samples
    }
}
