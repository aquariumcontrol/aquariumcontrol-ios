//
//  FeedProfile.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.09.23.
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

struct FeedProfileContainer: Identifiable, Codable, FeedProfileProvider {
    let id: UUID
    var feedProfile: FeedProfile
    var phases: [FeedProfilePhaseContainer]
    
    // Computed property satisfies protocol without taking up memory
    var profileId: Int {
        Int(feedProfile.profileID)
    }

    // Computed property satisfies protocol without taking up memory
    var profileName: String {
        feedProfile.profileName
    }
    
    // Computed property satisfies protocol with getter and setter
    var feedProfilePhases: [FeedProfilePhaseContainer] {
        get {
            return phases
        }
        set {
            phases = newValue
        }
    }
    
    enum CodingKeys: String, CodingKey {
        case profileId
        case profileName
    }
    
    struct DynamicKey: CodingKey {
        var stringValue: String
        init?(stringValue: String) { self.stringValue = stringValue }
        var intValue: Int?
        init?(intValue: Int) { return nil }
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
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let dynamicContainer = try decoder.container(keyedBy: DynamicKey.self)
        
        self.id = UUID()
        
        // Handle String vs Int for profileId
        let profileId = if let idInt = try? container.decode(Int.self, forKey: .profileId) {
            idInt
        } else if let idString = try? container.decode(String.self, forKey: .profileId) {
            Int(idString) ?? 0
        } else {
            0
        }
        
        let profileName = try container.decode(String.self, forKey: .profileName)
        
        var tempPhaseContainers: [FeedProfilePhaseContainer] = []
        var tempPhases: [FeedProfilePhase] = []
        
        for i in 1...10 {
            let index = String(format: "%02d", i)
            
            func decodeVal<T: LosslessStringConvertible & Decodable>(_ prefix: String, _ suffix: String, type: T.Type) -> T? {
                let keyName = "\(prefix)\(index)\(suffix)"
                guard let key = DynamicKey(stringValue: keyName) else { return nil }
                
                if let val = try? dynamicContainer.decode(T.self, forKey: key) { return val }
                if let strVal = try? dynamicContainer.decode(String.self, forKey: key) {
                    if type == Bool.self { return (strVal == "1" || strVal.lowercased() == "true") as? T }
                    return T(strVal)
                }
                return nil
            }
            
            let tempPauseDuration = Double(decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.duration.rawValue, type: Int.self) ?? 0)
            let tempPauseSkimmer = decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.skimmer.rawValue, type: Bool.self) ?? false
            let tempPauseMainPump1 = decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.mainPump1.rawValue, type: Bool.self) ?? false
            let tempPauseMainPump2 = decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.mainPump2.rawValue, type: Bool.self) ?? false
            let tempPauseAuxPump1 = decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.auxPump1.rawValue, type: Bool.self) ?? false
            let tempPauseAuxPump2 = decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.auxPump2.rawValue, type: Bool.self) ?? false
            let tempFeedDuration = Double(decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.duration.rawValue, type: Int.self) ?? 0)
            let tempFeedSkimmer = decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.skimmer.rawValue, type: Bool.self) ?? false
            let tempFeedMainPump1 = decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.mainPump1.rawValue, type: Bool.self) ?? false
            let tempFeedMainPump2 = decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.mainPump2.rawValue, type: Bool.self) ?? false
            let tempFeedAuxPump1 = decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.auxPump1.rawValue, type: Bool.self) ?? false
            let tempFeedAuxPump2 = decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.auxPump1.rawValue, type: Bool.self) ?? false
            
            tempPhaseContainers.append(FeedProfilePhaseContainer(
                idx: i,
                pauseDuration: tempPauseDuration,
                pauseSkimmer: tempPauseSkimmer,
                pauseMainPump1: tempPauseMainPump1,
                pauseMainPump2: tempPauseMainPump2,
                pauseAuxPump1: tempPauseAuxPump1,
                pauseAuxPump2: tempPauseAuxPump2,
                feedDuration: tempFeedDuration,
                feedSkimmer: tempFeedSkimmer,
                feedMainPump1: tempFeedMainPump1,
                feedMainPump2: tempFeedMainPump2,
                feedAuxPump1: tempFeedAuxPump1,
                feedAuxPump2: tempFeedAuxPump2
            ))

            // for constructing FeedProfilePhase. The data is not actually used.
            // This has to be refactored after alignment of data classes.
            tempPhases.append(
                FeedProfilePhase(
                    duration: tempPauseDuration,
                    skimmer: tempPauseSkimmer,
                    mainPump1: tempPauseMainPump1,
                    mainPump2: tempPauseMainPump2,
                    auxPump1: tempPauseAuxPump1,
                    auxPump2: tempPauseAuxPump2,
                    isPause: true,
                    idx: Int32(i * 2 - 1)
                )
            )
            tempPhases.append(
                FeedProfilePhase(
                    duration: tempFeedDuration,
                    skimmer:tempFeedSkimmer,
                    mainPump1: tempFeedMainPump1,
                    mainPump2: tempFeedMainPump2,
                    auxPump1: tempFeedAuxPump1,
                    auxPump2: tempFeedAuxPump2,
                    isPause: false,
                    idx: Int32(i * 2)
                )
            )
        }

        phases = tempPhaseContainers
        
        self.feedProfile = FeedProfile(
            profileID: Int32(profileId),
            profileName: profileName,
            feedProfilePhases: tempPhases
        )
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(profileId, forKey: .profileId)
        try container.encode(profileName, forKey: .profileName)
    }
}
