//
//  FeedSchedulePostRemoveEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

@MainActor class FeedSchedulePostRemoveEntry: ObservableObject {
    private var feedScheduleGetEntries: FeedScheduleGetEntries?

    func completionHandler() {
        // reload data for correct display of decreased feed schedule entries
        guard let myFeedScheduleGetEntries = feedScheduleGetEntries else { return }
        myFeedScheduleGetEntries.loadData()
    }
    
    init(serverProfile: ServerProfile?, feedScheduleEntry: FeedScheduleEntry, feedScheduleGetEntries: FeedScheduleGetEntries?) {
        guard feedScheduleGetEntries != nil else {
            return
        }
        self.feedScheduleGetEntries = feedScheduleGetEntries
        
        let subPage = "postRemoveFeedScheduleEntry.php"
        
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        let sqlTimeStampString = dateFormatter.string(from: feedScheduleEntry.timestamp)

        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            FeedPostLabel.timestamp.rawValue: sqlTimeStampString,
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
