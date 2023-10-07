//
//  FeedProfileGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import Foundation

@MainActor class FeedProfileGetData : FeedProfileDataProvider {
    @Published var feedProfileStringData: [FeedStringProfile]
    @Published var feedProfileDataContainer: FeedProfileDataContainer
    
    private let subPage = "getFeedProfiles.php"
    private let serverProfile: ServerProfile?
    
    func setFeedProfileData(feedProfileData: [FeedProfile]) {
        self.feedProfileDataContainer = FeedProfileDataContainer(feedProfileData: feedProfileData)
    }
    
    func loadData() {
        guard
            let serverProfile = self.serverProfile
        else {
            print ("FeedProfileGetData: Invalid server profile.")
            return
        }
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
    
    init(serverProfile: ServerProfile?) {
        self.feedProfileStringData = [FeedStringProfile]()
        self.serverProfile = serverProfile
        self.feedProfileDataContainer = FeedProfileDataContainer(feedProfileData: [FeedProfile]())
        loadData()
    }
}
