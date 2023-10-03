//
//  FeedEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import Foundation

struct FeedEvent: Codable, Identifiable {
    let id: UUID
    let timestamp: Date
    let profileName: String
    let feederOnTime: Double
    let profileIdx: Int
    
    init(feedStringEvent: FeedStringEvent, dateFormatter: DateFormatter) {
        self.id = UUID()
        self.timestamp=dateFormatter.date(from: feedStringEvent.Timestamp) ?? Date()
        self.profileIdx=Int(feedStringEvent.ProfileIdx) ?? 0
        self.feederOnTime=Double(feedStringEvent.FeederOnTime) ?? 0.0
        self.profileName = feedStringEvent.ProfileName
    }
    
    init(timestamp: Date, profileName: String, feederOnTime: Double, profileIdx: Int) {
        self.id = UUID()
        self.timestamp = timestamp
        self.profileName = profileName
        self.profileIdx = profileIdx
        self.feederOnTime = feederOnTime
    }
}

