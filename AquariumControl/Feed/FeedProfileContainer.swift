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

struct FeedProfileContainer: Identifiable, FeedProfileProvider {
    let id: UUID
    var feedProfile: FeedProfile
    var phases: [FeedProfilePhaseContainer]
    
    var profileId: Int { Int(feedProfile.profileID) }
    var profileName: String { feedProfile.profileName }
    
    var feedProfilePhases: [FeedProfilePhaseContainer] {
        get { phases }
        set { phases = newValue }
    }
    
    init(feedProfile: FeedProfile) {
        self.id = UUID()
        self.feedProfile = feedProfile
        
        // KMP phases are alternate Pause/Feed (20 total)
        // iOS expects 10 containers, each holding one Pause and one Feed
        var mappedPhases: [FeedProfilePhaseContainer] = []
        let phases = feedProfile.feedProfilePhases
        for i in 0..<10 {
            let pauseIdx = i * 2
            let feedIdx = i * 2 + 1
            if feedIdx < phases.count {
                mappedPhases.append(FeedProfilePhaseContainer(
                    idx: i + 1,
                    pause: phases[pauseIdx],
                    feed: phases[feedIdx]
                ))
            }
        }
        self.phases = mappedPhases
    }

    // Memberwise initializer for Mock Data
    init(profileId: Int, profileName: String, phases: [FeedProfilePhaseContainer] = []) {
        self.id = UUID()
        self.feedProfile = FeedProfile(
            profileID: Int32(profileId),
            profileName: profileName,
            feedProfilePhases: []
        )
        self.phases = phases
    }
}


#if DEBUG
class FeedProfileMockData: FeedProfileProvider {
    let id = UUID()
    var phases = [FeedProfilePhaseContainer]()
    let profileName: String
    let profileId: Int
    
    func appendPhases() {
        phases.append(FeedProfilePhaseContainer(
            idx: 0,
            pauseDuration: 500, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true,
            feedDuration: 2500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true,
        ))
        phases.append(FeedProfilePhaseContainer(
            idx: 1,
            pauseDuration: 600, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true,
            feedDuration: 3500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: false
        ))
        phases.append(FeedProfilePhaseContainer(
            idx: 2,
            pauseDuration: 700, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true,
            feedDuration: 4500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: false, feedAuxPump2: true
        ))
        phases.append(FeedProfilePhaseContainer(
            idx: 3,
            pauseDuration: 800, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true,
            feedDuration: 5500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: false, feedAuxPump1: true, feedAuxPump2: true
        ))
        phases.append(FeedProfilePhaseContainer(
            idx: 4,
           pauseDuration: 900, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true,
            feedDuration: 6500, feedSkimmer: true, feedMainPump1: false, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true
        ))
        phases.append(FeedProfilePhaseContainer(
            idx: 5,
            pauseDuration: 1000, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true,
            feedDuration: 5500, feedSkimmer: false, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true
        ))
        phases.append(FeedProfilePhaseContainer(
            idx: 6,
            pauseDuration: 900, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: false,
            feedDuration: 4500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true
        ))
        phases.append(FeedProfilePhaseContainer(
            idx: 7,
            pauseDuration: 800, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: false, pauseAuxPump2: true,
            feedDuration: 3500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true
        ))
        phases.append(FeedProfilePhaseContainer(
            idx: 8,
            pauseDuration: 700, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: false, pauseAuxPump1: true, pauseAuxPump2: true,
            feedDuration: 2500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true
        ))
        phases.append(FeedProfilePhaseContainer(
            idx: 9,
            pauseDuration: 600, pauseSkimmer: true, pauseMainPump1: false, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true,
            feedDuration: 1500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true
        ))
    }
    
    init() {
        // mock data for preview
        profileId = 99
        profileName = "Preview"
        appendPhases()
    }
    
    init(profileId: Int, profileName: String) {
        self.profileId = profileId
        self.profileName = profileName
    }
}
#endif
