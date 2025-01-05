//
//  FeedSchedulePostNewEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//  Updated on 04.01.2025 with completionHandler
//

import Foundation

import Foundation

@MainActor class FeedSchedulePostNewEntry: ObservableObject {
    private let feedScheduleGetEntries: FeedScheduleGetEntries
    
    func completionHandler() {
        // reload data for correct display of increase feed schedule entries
        feedScheduleGetEntries.loadData()
    }
    
    init(serverProfile: ServerProfile?,
         feedProfile: any FeedProfileProvider,
         feedScheduleGetEntries: FeedScheduleGetEntries,
         date: Date,
         repeatDaily: Bool) {
        self.feedScheduleGetEntries = feedScheduleGetEntries
        
        let subPage = "scheduleFeedProfile.php"
        
        // for converting to SQL timestamp format
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        let sqlTimeStampString = dateFormatter.string(from: date)
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            FeedPostLabel.profileName.rawValue: feedProfile.profileName,
            FeedPostLabel.timestamp.rawValue: sqlTimeStampString,
            FeedPostLabel.repeatDaily.rawValue: repeatDaily ? "1" : "0"
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
