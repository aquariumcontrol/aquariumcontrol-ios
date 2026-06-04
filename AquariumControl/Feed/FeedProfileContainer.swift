//
//  FeedProfileContainer.swift
//  AquariumControl
//
//  Created by Uwe Martin on 23.05.26.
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
    
    init() {
        self.profileId = 99
        self.profileName = "Preview"
        for i in 0..<10 {
            self.phases.append(FeedProfilePhaseContainer.mock(idx: i + 1))
        }
    }
    
    init(profileId: Int, profileName: String) {
        self.profileId = profileId
        self.profileName = profileName
    }
}
#endif
