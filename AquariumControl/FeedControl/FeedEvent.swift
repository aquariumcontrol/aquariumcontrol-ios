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
        id = UUID()
        timestamp=dateFormatter.date(from: feedStringEvent.Timestamp) ?? Date()
        profileIdx=Int(feedStringEvent.ProfileIdx) ?? 0
        feederOnTime=Double(feedStringEvent.FeederOnTime) ?? 0.0
        profileName = feedStringEvent.ProfileName
    }
}

