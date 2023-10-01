//
//  FeedScheduleEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

struct FeedScheduleEntry {
    let id: UUID
    let timestamp: Date
    let profileName: String
    let repeatDaily: Bool
    let dateFormatter: DateFormatter
    
    var stringRepresentation: String {
        let timeStampString = dateFormatter.string(from: timestamp)
        let repeatDailyString = repeatDaily ? "Yes" : "No"
        return "\(timeStampString): \(profileName) [Daily: \(repeatDailyString)]"
    }
    
    init(feedStringScheduleEntry: FeedStringScheduleEntry, dateFormatter: DateFormatter) {
        self.id = UUID()
        self.timestamp = dateFormatter.date(from: feedStringScheduleEntry.TimeStamp) ?? Date()
        self.profileName = feedStringScheduleEntry.ProfileName
        self.repeatDaily = (feedStringScheduleEntry.IsDaily == "1")
        self.dateFormatter = dateFormatter
    }
    
    init(profileName: String, repeatDaily: Bool) {
        // this initializer is only used by preview
        self.id = UUID()
        self.timestamp = Date()
        self.profileName = profileName
        self.repeatDaily = repeatDaily
        self.dateFormatter = DateFormatter()
    }
}
