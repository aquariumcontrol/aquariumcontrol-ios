//
//  FeedScheduleGetEntries.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

@MainActor class FeedScheduleGetEntries: FeedScheduleEntriesProvider {
    @Published var feedScheduleEntries: [FeedScheduleEntry]
    
    private let subPage = "getFeedSchedule.php"
    private let serverProfile: ServerProfile?
    
    func setFeedScheduleEntries(feedScheduleEntries: [FeedScheduleEntry]) {
        self.feedScheduleEntries = feedScheduleEntries
    }
    
    @MainActor func loadData() {
        guard
            let serverProfile = self.serverProfile
        else {
            print ("FeedScheduleGetEntries: Invalid server profile.")
            return
        }
        GetData().decoded([FeedStringScheduleEntry].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempFeedScheduleEntries = [FeedScheduleEntry]()

            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

            for stringSample in data {
                tempFeedScheduleEntries.append(FeedScheduleEntry(feedStringScheduleEntry: stringSample, dateFormatter: dateFormatter))
            }
            //print("FeedScheduleGetEntries: Retrieved \(tempFeedScheduleEntries.count) entries.")
            Task {
                self.setFeedScheduleEntries(feedScheduleEntries: tempFeedScheduleEntries)
            }
        }
    }
    
    init(serverProfile: ServerProfile?) {
        self.feedScheduleEntries = [FeedScheduleEntry]()
        self.serverProfile = serverProfile
                
        loadData()
    }
}
