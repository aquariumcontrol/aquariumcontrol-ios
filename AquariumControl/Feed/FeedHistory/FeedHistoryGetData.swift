//
//  FeedGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import Foundation

@MainActor class FeedHistoryGetData: FeedHistoryDataProvider {
    @Published var feedHistoryStringData: [FeedStringEvent]
    @Published var feedHistoryData: [FeedEvent]
    
    func setFeedHistoryData(feedHistoryData: [FeedEvent]) {
        self.feedHistoryData = feedHistoryData
    }
    
    init(serverProfile: ServerProfile?, scope: HistoryScope) {
        guard
            let serverProfile = serverProfile
        else {
            feedHistoryStringData = [FeedStringEvent]()
            feedHistoryData = [FeedEvent]()
            print ("FeedHistoryGetData: Invalid server profile.")
            return
        }
        
        var subPage: String
        switch(scope) {
        case .Day: subPage = "getFeedEvents24h.php"
        case .Week: subPage = "getFeedEvents7d.php"
        }
        
        self.feedHistoryData = [FeedEvent]()
        self.feedHistoryStringData = [FeedStringEvent]()
        
        GetData().decoded([FeedStringEvent].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempFeedData = [FeedEvent]()
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            
            for stringSample in data {
                tempFeedData.append(FeedEvent(feedStringEvent: stringSample, dateFormatter: dateFormatter))
            }
            Task {
                self.setFeedHistoryData(feedHistoryData: tempFeedData)
            }
        }
    }
}
