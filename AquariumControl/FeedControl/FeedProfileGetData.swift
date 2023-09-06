//
//  FeedProfileGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import Foundation

@MainActor class FeedProfileGetData : ObservableObject {
    @Published var feedProfileStringData: [FeedStringProfile]
    @Published var feedProfileData: [FeedProfile]
    
    func setFeedProfileData(feedProfileData: [FeedProfile]) {
        self.feedProfileData = feedProfileData
    }
    
    init(serverProfile: ServerProfile?) {
        feedProfileStringData = [FeedStringProfile]()
        feedProfileData = [FeedProfile]()

        guard
            let serverProfile = serverProfile
        else {
            print ("FeedProfileGetData: Invalid server profile.")
            return
        }
        
        let subPage = "getFeedProfiles.php"
               
        GetData().decoded([FeedStringProfile].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempFeedProfileData = [FeedProfile]()
                        
            for stringSample in data {
                tempFeedProfileData.append(FeedProfile(feedStringProfile: stringSample))
            }
            Task {
                self.setFeedProfileData(feedProfileData: tempFeedProfileData)
            }
        }
    }
}
