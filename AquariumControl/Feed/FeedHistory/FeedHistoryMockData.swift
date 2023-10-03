//
//  FeedHistoryMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.10.23.
//

import Foundation

class FeedHistoryMockData: FeedHistoryDataProvider {
    var feedHistoryData: [FeedEvent]
    
    init() {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "YYYY-MM-dd HH:mm:ss"
        
        feedHistoryData = [FeedEvent]()
        feedHistoryData.append(FeedEvent(timestamp: dateFormatter.date(from: "2023-10-03 07:00:00")!, profileName: "Preview 1", feederOnTime: 20.0, profileIdx: 1))
        feedHistoryData.append(FeedEvent(timestamp: dateFormatter.date(from: "2023-10-03 08:30:00")!, profileName: "Preview 1", feederOnTime: 20.0, profileIdx: 1))
        feedHistoryData.append(FeedEvent(timestamp: dateFormatter.date(from: "2023-10-03 09:00:20")!, profileName: "Preview 1", feederOnTime: 20.0, profileIdx: 1))
    }
}
