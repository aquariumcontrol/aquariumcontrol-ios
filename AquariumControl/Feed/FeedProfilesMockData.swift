//
//  FeedProfilesMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.10.23.
//

import Foundation

class FeedProfilesMockData: FeedProfileDataProvider {
    var feedProfileDataContainer: FeedProfileDataContainer
    
    init() {
        var feedProfiles = [any FeedProfileProvider]()
        feedProfiles.append(FeedProfileMockData(profileId: 199, profileName: "Preview199"))
        feedProfiles.append(FeedProfileMockData(profileId: 299, profileName: "Preview299"))
        feedProfiles.append(FeedProfileMockData(profileId: 399, profileName: "Preview399"))

        feedProfileDataContainer = FeedProfileDataContainer(feedProfileData: feedProfiles)
    }
}
