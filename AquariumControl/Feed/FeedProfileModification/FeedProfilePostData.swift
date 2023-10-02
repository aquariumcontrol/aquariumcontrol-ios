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
            
            FeedPostLabel.profileName.rawValue: feedProfile.profileName,
            
            FeedPostLabel.pause01Duration.rawValue: String(feedProfile.phases[0].pauseDuration),
            FeedPostLabel.pause01Skimmer.rawValue: (feedProfile.phases[0].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause01MPmp1.rawValue: (feedProfile.phases[0].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause01MPmp2.rawValue: (feedProfile.phases[0].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause01APmp1.rawValue: (feedProfile.phases[0].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause01APmp2.rawValue: (feedProfile.phases[0].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed01Duration.rawValue: String(feedProfile.phases[0].feedDuration),
            FeedPostLabel.feed01Skimmer.rawValue: (feedProfile.phases[0].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed01MPmp1.rawValue: (feedProfile.phases[0].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed01MPmp2.rawValue: (feedProfile.phases[0].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed01APmp1.rawValue: (feedProfile.phases[0].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed01APmp2.rawValue: (feedProfile.phases[0].feedAPmp2) ? "1" : "0",

            FeedPostLabel.pause02Duration.rawValue: String(feedProfile.phases[1].pauseDuration),
            FeedPostLabel.pause02Skimmer.rawValue: (feedProfile.phases[1].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause02MPmp1.rawValue: (feedProfile.phases[1].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause02MPmp2.rawValue: (feedProfile.phases[1].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause02APmp1.rawValue: (feedProfile.phases[1].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause02APmp2.rawValue: (feedProfile.phases[1].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed02Duration.rawValue: String(feedProfile.phases[1].feedDuration),
            FeedPostLabel.feed02Skimmer.rawValue: (feedProfile.phases[1].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed02MPmp1.rawValue: (feedProfile.phases[1].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed02MPmp2.rawValue: (feedProfile.phases[1].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed02APmp1.rawValue: (feedProfile.phases[1].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed02APmp2.rawValue: (feedProfile.phases[1].feedAPmp2) ? "1" : "0",

            FeedPostLabel.pause03Duration.rawValue: String(feedProfile.phases[2].pauseDuration),
            FeedPostLabel.pause03Skimmer.rawValue: (feedProfile.phases[2].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause03MPmp1.rawValue: (feedProfile.phases[2].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause03MPmp2.rawValue: (feedProfile.phases[2].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause03APmp1.rawValue: (feedProfile.phases[2].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause03APmp2.rawValue: (feedProfile.phases[2].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed03Duration.rawValue: String(feedProfile.phases[2].feedDuration),
            FeedPostLabel.feed03Skimmer.rawValue: (feedProfile.phases[2].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed03MPmp1.rawValue: (feedProfile.phases[2].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed03MPmp2.rawValue: (feedProfile.phases[2].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed03APmp1.rawValue: (feedProfile.phases[2].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed03APmp2.rawValue: (feedProfile.phases[2].feedAPmp2) ? "1" : "0",

            FeedPostLabel.pause04Duration.rawValue: String(feedProfile.phases[3].pauseDuration),
            FeedPostLabel.pause04Skimmer.rawValue: (feedProfile.phases[3].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause04MPmp1.rawValue: (feedProfile.phases[3].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause04MPmp2.rawValue: (feedProfile.phases[3].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause04APmp1.rawValue: (feedProfile.phases[3].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause04APmp2.rawValue: (feedProfile.phases[3].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed04Duration.rawValue: String(feedProfile.phases[3].feedDuration),
            FeedPostLabel.feed04Skimmer.rawValue: (feedProfile.phases[3].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed04MPmp1.rawValue: (feedProfile.phases[3].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed04MPmp2.rawValue: (feedProfile.phases[3].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed04APmp1.rawValue: (feedProfile.phases[3].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed04APmp2.rawValue: (feedProfile.phases[3].feedAPmp2) ? "1" : "0",

            FeedPostLabel.pause05Duration.rawValue: String(feedProfile.phases[4].pauseDuration),
            FeedPostLabel.pause05Skimmer.rawValue: (feedProfile.phases[4].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause05MPmp1.rawValue: (feedProfile.phases[4].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause05MPmp2.rawValue: (feedProfile.phases[4].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause05APmp1.rawValue: (feedProfile.phases[4].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause05APmp2.rawValue: (feedProfile.phases[4].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed05Duration.rawValue: String(feedProfile.phases[4].feedDuration),
            FeedPostLabel.feed05Skimmer.rawValue: (feedProfile.phases[4].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed05MPmp1.rawValue: (feedProfile.phases[4].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed05MPmp2.rawValue: (feedProfile.phases[4].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed05APmp1.rawValue: (feedProfile.phases[4].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed05APmp2.rawValue: (feedProfile.phases[4].feedAPmp2) ? "1" : "0",

            FeedPostLabel.pause06Duration.rawValue: String(feedProfile.phases[5].pauseDuration),
            FeedPostLabel.pause06Skimmer.rawValue: (feedProfile.phases[5].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause06MPmp1.rawValue: (feedProfile.phases[5].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause06MPmp2.rawValue: (feedProfile.phases[5].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause06APmp1.rawValue: (feedProfile.phases[5].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause06APmp2.rawValue: (feedProfile.phases[5].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed06Duration.rawValue: String(feedProfile.phases[5].feedDuration),
            FeedPostLabel.feed06Skimmer.rawValue: (feedProfile.phases[5].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed06MPmp1.rawValue: (feedProfile.phases[5].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed06MPmp2.rawValue: (feedProfile.phases[5].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed06APmp1.rawValue: (feedProfile.phases[5].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed06APmp2.rawValue: (feedProfile.phases[5].feedAPmp2) ? "1" : "0",

            FeedPostLabel.pause07Duration.rawValue: String(feedProfile.phases[6].pauseDuration),
            FeedPostLabel.pause07Skimmer.rawValue: (feedProfile.phases[6].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause07MPmp1.rawValue: (feedProfile.phases[6].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause07MPmp2.rawValue: (feedProfile.phases[6].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause07APmp1.rawValue: (feedProfile.phases[6].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause07APmp2.rawValue: (feedProfile.phases[6].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed07Duration.rawValue: String(feedProfile.phases[6].feedDuration),
            FeedPostLabel.feed07Skimmer.rawValue: (feedProfile.phases[6].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed07MPmp1.rawValue: (feedProfile.phases[6].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed07MPmp2.rawValue: (feedProfile.phases[6].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed07APmp1.rawValue: (feedProfile.phases[6].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed07APmp2.rawValue: (feedProfile.phases[6].feedAPmp2) ? "1" : "0",

            FeedPostLabel.pause08Duration.rawValue: String(feedProfile.phases[7].pauseDuration),
            FeedPostLabel.pause08Skimmer.rawValue: (feedProfile.phases[7].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause08MPmp1.rawValue: (feedProfile.phases[7].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause08MPmp2.rawValue: (feedProfile.phases[7].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause08APmp1.rawValue: (feedProfile.phases[7].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause08APmp2.rawValue: (feedProfile.phases[7].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed08Duration.rawValue: String(feedProfile.phases[7].feedDuration),
            FeedPostLabel.feed08Skimmer.rawValue: (feedProfile.phases[7].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed08MPmp1.rawValue: (feedProfile.phases[7].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed08MPmp2.rawValue: (feedProfile.phases[7].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed08APmp1.rawValue: (feedProfile.phases[7].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed08APmp2.rawValue: (feedProfile.phases[7].feedAPmp2) ? "1" : "0",

            FeedPostLabel.pause09Duration.rawValue: String(feedProfile.phases[8].pauseDuration),
            FeedPostLabel.pause09Skimmer.rawValue: (feedProfile.phases[8].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause09MPmp1.rawValue: (feedProfile.phases[8].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause09MPmp2.rawValue: (feedProfile.phases[8].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause09APmp1.rawValue: (feedProfile.phases[8].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause09APmp2.rawValue: (feedProfile.phases[8].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed09Duration.rawValue: String(feedProfile.phases[8].feedDuration),
            FeedPostLabel.feed09Skimmer.rawValue: (feedProfile.phases[8].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed09MPmp1.rawValue: (feedProfile.phases[8].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed09MPmp2.rawValue: (feedProfile.phases[8].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed09APmp1.rawValue: (feedProfile.phases[8].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed09APmp2.rawValue: (feedProfile.phases[8].feedAPmp2) ? "1" : "0",

            FeedPostLabel.pause10Duration.rawValue: String(feedProfile.phases[9].pauseDuration),
            FeedPostLabel.pause10Skimmer.rawValue: (feedProfile.phases[9].pauseSkimmer) ? "1" : "0",
            FeedPostLabel.pause10MPmp1.rawValue: (feedProfile.phases[9].pauseMPmp1) ? "1" : "0",
            FeedPostLabel.pause10MPmp2.rawValue: (feedProfile.phases[9].pauseMPmp2) ? "1" : "0",
            FeedPostLabel.pause10APmp1.rawValue: (feedProfile.phases[9].pauseAPmp1) ? "1" : "0",
            FeedPostLabel.pause10APmp2.rawValue: (feedProfile.phases[9].pauseAPmp2) ? "1" : "0",
            FeedPostLabel.feed10Duration.rawValue: String(feedProfile.phases[9].feedDuration),
            FeedPostLabel.feed10Skimmer.rawValue: (feedProfile.phases[9].feedSkimmer) ? "1" : "0",
            FeedPostLabel.feed10MPmp1.rawValue: (feedProfile.phases[9].feedMPmp1) ? "1" : "0",
            FeedPostLabel.feed10MPmp2.rawValue: (feedProfile.phases[9].feedMPmp2) ? "1" : "0",
            FeedPostLabel.feed10APmp1.rawValue: (feedProfile.phases[9].feedAPmp1) ? "1" : "0",
            FeedPostLabel.feed10APmp2.rawValue: (feedProfile.phases[9].feedAPmp2) ? "1" : "0",
        ]

        guard let unwrappedServerProfile = serverProfile else { return }
        
        _ = PostData(serverProfile: unwrappedServerProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
