//
//  FeedScheduleEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

struct FeedScheduleEntry: Codable, Identifiable {
    let id: UUID
    let timestamp: Date
    let profileName: String
    let repeatDaily: Bool
    
    init(feedStringScheduleEntry: FeedStringScheduleEntry, dateFormatter: DateFormatter) {
        id = UUID()
        timestamp = dateFormatter.date(from: feedStringScheduleEntry.TimeStamp) ?? Date()
        profileName = feedStringScheduleEntry.ProfileName
        repeatDaily = (feedStringScheduleEntry.IsDaily == "1")
    }
}
