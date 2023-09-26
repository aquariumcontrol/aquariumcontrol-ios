//
//  FeedSchedulePostNewEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

import Foundation

@MainActor class FeedSchedulePostNewEntry: ObservableObject {
    func completionHandler() {
        // @todo: reload schedule data for correct display of schedule
    }
    
    init(serverProfile: ServerProfile?, feedProfile: FeedProfile, date: Date, repeatDaily: Bool) {
        let subPage = "scheduleFeedProfileC.php"
        
        // for converting to SQL timestamp format
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        let sqlTimeStampString = dateFormatter.string(from: date)
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            FeedControlPostLabel.profileName.rawValue: feedProfile.profileName,
            FeedControlPostLabel.timestamp.rawValue: sqlTimeStampString,
            FeedControlPostLabel.repeatDaily.rawValue: repeatDaily ? "1" : "0"
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
