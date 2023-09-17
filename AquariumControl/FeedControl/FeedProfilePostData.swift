//
//  FeedProfilePostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.09.23.
//

import Foundation

@MainActor class FeedProfilePostData: ObservableObject {
    
    func completionHandler() {
        // don't need to wait for anything to complete
    }

    init(serverProfile: ServerProfile?, feedProfile : FeedProfile) {
        let subPage = "updateFeedProfile.php"
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            
            FeedControlPostLabel.profileName.rawValue: feedProfile.profileName,
            
            FeedControlPostLabel.pause01Duration.rawValue: String(feedProfile.phases[0].pauseDuration),
            FeedControlPostLabel.pause01Skimmer.rawValue: (feedProfile.phases[0].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause01MPmp1.rawValue: (feedProfile.phases[0].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause01MPmp2.rawValue: (feedProfile.phases[0].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause01APmp1.rawValue: (feedProfile.phases[0].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause01APmp2.rawValue: (feedProfile.phases[0].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed01Duration.rawValue: String(feedProfile.phases[0].feedDuration),
            FeedControlPostLabel.feed01Skimmer.rawValue: (feedProfile.phases[0].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed01MPmp1.rawValue: (feedProfile.phases[0].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed01MPmp2.rawValue: (feedProfile.phases[0].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed01APmp1.rawValue: (feedProfile.phases[0].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed01APmp2.rawValue: (feedProfile.phases[0].feedAPmp2) ? "1" : "0",

            FeedControlPostLabel.pause02Duration.rawValue: String(feedProfile.phases[1].pauseDuration),
            FeedControlPostLabel.pause02Skimmer.rawValue: (feedProfile.phases[1].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause02MPmp1.rawValue: (feedProfile.phases[1].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause02MPmp2.rawValue: (feedProfile.phases[1].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause02APmp1.rawValue: (feedProfile.phases[1].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause02APmp2.rawValue: (feedProfile.phases[1].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed02Duration.rawValue: String(feedProfile.phases[1].feedDuration),
            FeedControlPostLabel.feed02Skimmer.rawValue: (feedProfile.phases[1].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed02MPmp1.rawValue: (feedProfile.phases[1].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed02MPmp2.rawValue: (feedProfile.phases[1].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed02APmp1.rawValue: (feedProfile.phases[1].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed02APmp2.rawValue: (feedProfile.phases[1].feedAPmp2) ? "1" : "0",

            FeedControlPostLabel.pause03Duration.rawValue: String(feedProfile.phases[2].pauseDuration),
            FeedControlPostLabel.pause03Skimmer.rawValue: (feedProfile.phases[2].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause03MPmp1.rawValue: (feedProfile.phases[2].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause03MPmp2.rawValue: (feedProfile.phases[2].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause03APmp1.rawValue: (feedProfile.phases[2].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause03APmp2.rawValue: (feedProfile.phases[2].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed03Duration.rawValue: String(feedProfile.phases[2].feedDuration),
            FeedControlPostLabel.feed03Skimmer.rawValue: (feedProfile.phases[2].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed03MPmp1.rawValue: (feedProfile.phases[2].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed03MPmp2.rawValue: (feedProfile.phases[2].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed03APmp1.rawValue: (feedProfile.phases[2].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed03APmp2.rawValue: (feedProfile.phases[2].feedAPmp2) ? "1" : "0",

            FeedControlPostLabel.pause04Duration.rawValue: String(feedProfile.phases[3].pauseDuration),
            FeedControlPostLabel.pause04Skimmer.rawValue: (feedProfile.phases[3].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause04MPmp1.rawValue: (feedProfile.phases[3].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause04MPmp2.rawValue: (feedProfile.phases[3].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause04APmp1.rawValue: (feedProfile.phases[3].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause04APmp2.rawValue: (feedProfile.phases[3].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed04Duration.rawValue: String(feedProfile.phases[3].feedDuration),
            FeedControlPostLabel.feed04Skimmer.rawValue: (feedProfile.phases[3].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed04MPmp1.rawValue: (feedProfile.phases[3].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed04MPmp2.rawValue: (feedProfile.phases[3].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed04APmp1.rawValue: (feedProfile.phases[3].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed04APmp2.rawValue: (feedProfile.phases[3].feedAPmp2) ? "1" : "0",

            FeedControlPostLabel.pause05Duration.rawValue: String(feedProfile.phases[4].pauseDuration),
            FeedControlPostLabel.pause05Skimmer.rawValue: (feedProfile.phases[4].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause05MPmp1.rawValue: (feedProfile.phases[4].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause05MPmp2.rawValue: (feedProfile.phases[4].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause05APmp1.rawValue: (feedProfile.phases[4].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause05APmp2.rawValue: (feedProfile.phases[4].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed05Duration.rawValue: String(feedProfile.phases[4].feedDuration),
            FeedControlPostLabel.feed05Skimmer.rawValue: (feedProfile.phases[4].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed05MPmp1.rawValue: (feedProfile.phases[4].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed05MPmp2.rawValue: (feedProfile.phases[4].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed05APmp1.rawValue: (feedProfile.phases[4].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed05APmp2.rawValue: (feedProfile.phases[4].feedAPmp2) ? "1" : "0",

            FeedControlPostLabel.pause06Duration.rawValue: String(feedProfile.phases[5].pauseDuration),
            FeedControlPostLabel.pause06Skimmer.rawValue: (feedProfile.phases[5].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause06MPmp1.rawValue: (feedProfile.phases[5].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause06MPmp2.rawValue: (feedProfile.phases[5].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause06APmp1.rawValue: (feedProfile.phases[5].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause06APmp2.rawValue: (feedProfile.phases[5].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed06Duration.rawValue: String(feedProfile.phases[5].feedDuration),
            FeedControlPostLabel.feed06Skimmer.rawValue: (feedProfile.phases[5].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed06MPmp1.rawValue: (feedProfile.phases[5].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed06MPmp2.rawValue: (feedProfile.phases[5].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed06APmp1.rawValue: (feedProfile.phases[5].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed06APmp2.rawValue: (feedProfile.phases[5].feedAPmp2) ? "1" : "0",

            FeedControlPostLabel.pause07Duration.rawValue: String(feedProfile.phases[6].pauseDuration),
            FeedControlPostLabel.pause07Skimmer.rawValue: (feedProfile.phases[6].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause07MPmp1.rawValue: (feedProfile.phases[6].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause07MPmp2.rawValue: (feedProfile.phases[6].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause07APmp1.rawValue: (feedProfile.phases[6].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause07APmp2.rawValue: (feedProfile.phases[6].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed07Duration.rawValue: String(feedProfile.phases[6].feedDuration),
            FeedControlPostLabel.feed07Skimmer.rawValue: (feedProfile.phases[6].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed07MPmp1.rawValue: (feedProfile.phases[6].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed07MPmp2.rawValue: (feedProfile.phases[6].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed07APmp1.rawValue: (feedProfile.phases[6].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed07APmp2.rawValue: (feedProfile.phases[6].feedAPmp2) ? "1" : "0",

            FeedControlPostLabel.pause08Duration.rawValue: String(feedProfile.phases[7].pauseDuration),
            FeedControlPostLabel.pause08Skimmer.rawValue: (feedProfile.phases[7].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause08MPmp1.rawValue: (feedProfile.phases[7].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause08MPmp2.rawValue: (feedProfile.phases[7].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause08APmp1.rawValue: (feedProfile.phases[7].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause08APmp2.rawValue: (feedProfile.phases[7].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed08Duration.rawValue: String(feedProfile.phases[7].feedDuration),
            FeedControlPostLabel.feed08Skimmer.rawValue: (feedProfile.phases[7].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed08MPmp1.rawValue: (feedProfile.phases[7].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed08MPmp2.rawValue: (feedProfile.phases[7].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed08APmp1.rawValue: (feedProfile.phases[7].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed08APmp2.rawValue: (feedProfile.phases[7].feedAPmp2) ? "1" : "0",

            FeedControlPostLabel.pause09Duration.rawValue: String(feedProfile.phases[8].pauseDuration),
            FeedControlPostLabel.pause09Skimmer.rawValue: (feedProfile.phases[8].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause09MPmp1.rawValue: (feedProfile.phases[8].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause09MPmp2.rawValue: (feedProfile.phases[8].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause09APmp1.rawValue: (feedProfile.phases[8].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause09APmp2.rawValue: (feedProfile.phases[8].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed09Duration.rawValue: String(feedProfile.phases[8].feedDuration),
            FeedControlPostLabel.feed09Skimmer.rawValue: (feedProfile.phases[8].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed09MPmp1.rawValue: (feedProfile.phases[8].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed09MPmp2.rawValue: (feedProfile.phases[8].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed09APmp1.rawValue: (feedProfile.phases[8].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed09APmp2.rawValue: (feedProfile.phases[8].feedAPmp2) ? "1" : "0",

            FeedControlPostLabel.pause10Duration.rawValue: String(feedProfile.phases[9].pauseDuration),
            FeedControlPostLabel.pause10Skimmer.rawValue: (feedProfile.phases[9].pauseSkimmer) ? "1" : "0",
            FeedControlPostLabel.pause10MPmp1.rawValue: (feedProfile.phases[9].pauseMPmp1) ? "1" : "0",
            FeedControlPostLabel.pause10MPmp2.rawValue: (feedProfile.phases[9].pauseMPmp2) ? "1" : "0",
            FeedControlPostLabel.pause10APmp1.rawValue: (feedProfile.phases[9].pauseAPmp1) ? "1" : "0",
            FeedControlPostLabel.pause10APmp2.rawValue: (feedProfile.phases[9].pauseAPmp2) ? "1" : "0",
            FeedControlPostLabel.feed10Duration.rawValue: String(feedProfile.phases[9].feedDuration),
            FeedControlPostLabel.feed10Skimmer.rawValue: (feedProfile.phases[9].feedSkimmer) ? "1" : "0",
            FeedControlPostLabel.feed10MPmp1.rawValue: (feedProfile.phases[9].feedMPmp1) ? "1" : "0",
            FeedControlPostLabel.feed10MPmp2.rawValue: (feedProfile.phases[9].feedMPmp2) ? "1" : "0",
            FeedControlPostLabel.feed10APmp1.rawValue: (feedProfile.phases[9].feedAPmp1) ? "1" : "0",
            FeedControlPostLabel.feed10APmp2.rawValue: (feedProfile.phases[9].feedAPmp2) ? "1" : "0",
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
