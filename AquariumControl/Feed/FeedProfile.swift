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

struct FeedProfile: Identifiable, Codable, FeedProfileProvider {
    let id: UUID
    let profileId: Int
    var profileName: String
    var phases: [FeedProfilePhase]
    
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
    init(profileId: Int, profileName: String, phases: [FeedProfilePhase] = []) {
        self.id = UUID()
        self.profileId = profileId
        self.profileName = profileName
        self.phases = phases
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let dynamicContainer = try decoder.container(keyedBy: DynamicKey.self)
        
        self.id = UUID()
        
        // Handle String vs Int for profileId
        if let idInt = try? container.decode(Int.self, forKey: .profileId) {
            self.profileId = idInt
        } else if let idString = try? container.decode(String.self, forKey: .profileId) {
            self.profileId = Int(idString) ?? 0
        } else {
            self.profileId = 0
        }
        
        self.profileName = try container.decode(String.self, forKey: .profileName)
        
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
            
            tempPhases.append(FeedProfilePhase(
                pauseDuration: Double(decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.duration.rawValue, type: Int.self) ?? 0),
                pauseSkimmer: decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.skimmer.rawValue, type: Bool.self) ?? false,
                pauseMainPump1: decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.mainPump1.rawValue, type: Bool.self) ?? false,
                pauseMainPump2: decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.mainPump2.rawValue, type: Bool.self) ?? false,
                pauseAuxPump1: decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.auxPump1.rawValue, type: Bool.self) ?? false,
                pauseAuxPump2: decodeVal(FeedApiParameter.pause.rawValue, FeedApiParameter.auxPump2.rawValue, type: Bool.self) ?? false,
                feedDuration: Double(decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.duration.rawValue, type: Int.self) ?? 0),
                feedSkimmer: decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.skimmer.rawValue, type: Bool.self) ?? false,
                feedMainPump1: decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.mainPump1.rawValue, type: Bool.self) ?? false,
                feedMainPump2: decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.mainPump2.rawValue, type: Bool.self) ?? false,
                feedAuxPump1: decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.auxPump1.rawValue, type: Bool.self) ?? false,
                feedAuxPump2: decodeVal(FeedApiParameter.feed.rawValue, FeedApiParameter.auxPump1.rawValue, type: Bool.self) ?? false
            ))
        }
        self.phases = tempPhases
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(profileId, forKey: .profileId)
        try container.encode(profileName, forKey: .profileName)
    }
}
