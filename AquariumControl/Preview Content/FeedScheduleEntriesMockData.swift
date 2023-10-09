//
//  FeedScheduleEntriesMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 08.10.23.
//

import Foundation

class FeedScheduleEntriesMockData: FeedScheduleEntriesProvider {
    var feedScheduleEntries: [FeedScheduleEntry]
    
    func loadData() {
        feedScheduleEntries.append(FeedScheduleEntry(profileName: "Preview entry 1", repeatDaily: true))
        feedScheduleEntries.append(FeedScheduleEntry(profileName: "Preview entry 2", repeatDaily: false))
        feedScheduleEntries.append(FeedScheduleEntry(profileName: "Preview entry 3", repeatDaily: true))
    }
    
    init() {
        feedScheduleEntries = [FeedScheduleEntry]()
        loadData()
    }
}
