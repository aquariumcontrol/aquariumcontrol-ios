//
//  FeedProfilesMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.10.23.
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
@MainActor
class FeedProfilesMockData: FeedProfileDataProvider {
    var feedProfileData: [FeedProfileContainer] = []
    
    init(feedProfileData: [FeedProfileContainer]) {
        self.feedProfileData = feedProfileData
    }

    static var mock: FeedProfilesMockData {
        FeedProfilesMockData(feedProfileData : [
            FeedProfileContainer(profileId: 199, profileName: "Preview199", phases: createMockPhases(idx: 0)),
            FeedProfileContainer(profileId: 299, profileName: "Preview299", phases: createMockPhases(idx: 1)),
            FeedProfileContainer(profileId: 399, profileName: "Preview399", phases: createMockPhases(idx: 2))
        ])
    }

    func loadData() async {
        // No-op for mock data
    }
    
    static func createMockPhases(idx: Int) -> [FeedProfilePhaseContainer] {
        // Returns two phases. Complete profile consists of 10 phases.
        return [
            FeedProfilePhaseContainer(
                idx: idx,
                pauseDuration: 5.50,
                pauseSkimmer: true,
                pauseMainPump1: true,
                pauseMainPump2: true,
                pauseAuxPump1: true,
                pauseAuxPump2: true,
                feedDuration: 2.500,
                feedSkimmer: true,
                feedMainPump1: true,
                feedMainPump2: true,
                feedAuxPump1: true,
                feedAuxPump2: true
            ),
            FeedProfilePhaseContainer(
                idx: idx,
                pauseDuration: 7.50,
                pauseSkimmer: true,
                pauseMainPump1: false,
                pauseMainPump2: true,
                pauseAuxPump1: false,
                pauseAuxPump2: true,
                feedDuration: 2.300,
                feedSkimmer: true,
                feedMainPump1: true,
                feedMainPump2: true,
                feedAuxPump1: true,
                feedAuxPump2: true
            ),
        ]
    }
}
#endif
