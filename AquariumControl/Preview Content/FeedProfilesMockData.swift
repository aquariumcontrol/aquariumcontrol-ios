//
//  FeedProfilesMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.10.23.
//

import Foundation

class FeedProfilesMockData: FeedProfileDataProvider {
    @MainActor var feedProfileData: [any FeedProfileProvider]
    
    init() {
        self.feedProfileData = [any FeedProfileProvider]()
        self.feedProfileData.append(FeedProfileMockData(profileId: 199, profileName: "Preview199"))
        self.feedProfileData.append(FeedProfileMockData(profileId: 299, profileName: "Preview299"))
        self.feedProfileData.append(FeedProfileMockData(profileId: 399, profileName: "Preview399"))
    }
}
