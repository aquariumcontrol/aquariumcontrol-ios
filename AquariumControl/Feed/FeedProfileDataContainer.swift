//
//  FeedProfileDataContainer.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.10.23.
//

import Foundation

class FeedProfileDataContainer: ObservableObject {
    @Published var feedProfileData: [any FeedProfileProvider]
    
    init(feedProfileData: [any FeedProfileProvider]) {
        self.feedProfileData = feedProfileData
    }
    
    init(feedProfile: any FeedProfileProvider) {
        // initializer for creating mock data
        feedProfileData = [any FeedProfileProvider]()
        feedProfileData.append(feedProfile)
    }
}
