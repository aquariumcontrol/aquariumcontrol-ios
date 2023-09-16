//
//  FeedProfilePostRemove.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
//

import Foundation

@MainActor class FeedProfilePostRemove: ObservableObject {
    private let feedProfileGetData: FeedProfileGetData
    
    func completionHandler() {
        // reload data for correct display of reduced number of feed profiles
        feedProfileGetData.loadData()
    }
    
    init(serverProfile: ServerProfile?, nameToBeRemoved : String, feedProfileGetData: FeedProfileGetData) {
        self.feedProfileGetData = feedProfileGetData
        
        let subPage = "postRemoveFeedProfile.php"
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            FeedProfilePostLabel.profileName.rawValue: nameToBeRemoved,
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
