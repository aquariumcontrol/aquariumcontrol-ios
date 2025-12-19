//
//  FeedProfile.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.09.23.
//

import Foundation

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
                pauseDuration: Int(decodeVal(FeedProfileApiParameter.pause.rawValue, FeedProfileApiParameter.duration.rawValue, type: Int.self) ?? 0),
                pauseSkimmer: decodeVal(FeedProfileApiParameter.pause.rawValue, FeedProfileApiParameter.skimmer.rawValue, type: Bool.self) ?? false,
                pauseMainPump1: decodeVal(FeedProfileApiParameter.pause.rawValue, FeedProfileApiParameter.mainPump1.rawValue, type: Bool.self) ?? false,
                pauseMainPump2: decodeVal(FeedProfileApiParameter.pause.rawValue, FeedProfileApiParameter.mainPump2.rawValue, type: Bool.self) ?? false,
                pauseAuxPump1: decodeVal(FeedProfileApiParameter.pause.rawValue, FeedProfileApiParameter.auxPump1.rawValue, type: Bool.self) ?? false,
                pauseAuxPump2: decodeVal(FeedProfileApiParameter.pause.rawValue, FeedProfileApiParameter.auxPump2.rawValue, type: Bool.self) ?? false,
                feedDuration: Int(decodeVal(FeedProfileApiParameter.feed.rawValue, FeedProfileApiParameter.duration.rawValue, type: Int.self) ?? 0),
                feedSkimmer: decodeVal(FeedProfileApiParameter.feed.rawValue, FeedProfileApiParameter.skimmer.rawValue, type: Bool.self) ?? false,
                feedMainPump1: decodeVal(FeedProfileApiParameter.feed.rawValue, FeedProfileApiParameter.mainPump1.rawValue, type: Bool.self) ?? false,
                feedMainPump2: decodeVal(FeedProfileApiParameter.feed.rawValue, FeedProfileApiParameter.mainPump2.rawValue, type: Bool.self) ?? false,
                feedAuxPump1: decodeVal(FeedProfileApiParameter.feed.rawValue, FeedProfileApiParameter.auxPump1.rawValue, type: Bool.self) ?? false,
                feedAuxPump2: decodeVal(FeedProfileApiParameter.feed.rawValue, FeedProfileApiParameter.auxPump1.rawValue, type: Bool.self) ?? false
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
