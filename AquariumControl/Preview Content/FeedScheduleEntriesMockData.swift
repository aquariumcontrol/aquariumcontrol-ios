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
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "YYYY-MM-dd HH:mm:ss"
        
        let date1 = dateFormatter.date(from: "2023-10-15 08:00:00")
        let date2 = dateFormatter.date(from: "2023-10-15 08:10:00")
        let date3 = dateFormatter.date(from: "2023-10-15 08:20:00")

        feedScheduleEntries.append(FeedScheduleEntry(timestamp: date1!, profileName: "Preview entry 1", repeatDaily: true, dateFormatter: dateFormatter))
        feedScheduleEntries.append(FeedScheduleEntry(timestamp: date2!, profileName: "Preview entry 2", repeatDaily: false, dateFormatter: dateFormatter))
        feedScheduleEntries.append(FeedScheduleEntry(timestamp: date3!, profileName: "Preview entry 3", repeatDaily: true, dateFormatter: dateFormatter))
    }
    
    init() {
        feedScheduleEntries = [FeedScheduleEntry]()
        loadData()
    }
}
