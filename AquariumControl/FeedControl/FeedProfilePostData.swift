//
//  FeedProfilePostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.09.23.
//

import Foundation

enum FeedProfilePostLabel: String {
    case profileName = "ProfileName"
    case profileId = "ProfileId"

    case pause01Duration = "pause01Duration"
    case pause01Skimmer = "pause01Skimmer"
    case pause01MPmp1 = "pause01MPmp1"
    case pause01MPmp2 = "pause01MPmp2"
    case pause01APmp1 = "pause01APmp1"
    case pause01APmp2 = "pause01APmp2"
    
    case feed01Duration = "feed01Duration"
    case feed01Skimmer = "feed01Skimmer"
    case feed01MPmp1 = "feed01MPmp1"
    case feed01MPmp2 = "feed01MPmp2"
    case feed01APmp1 = "feed01APmp1"
    case feed01APmp2 = "feed01APmp2"

    case pause02Duration = "pause02Duration"
    case pause02Skimmer = "pause02Skimmer"
    case pause02MPmp1 = "pause02MPmp1"
    case pause02MPmp2 = "pause02MPmp2"
    case pause02APmp1 = "pause02APmp1"
    case pause02APmp2 = "pause02APmp2"
    
    case feed02Duration = "feed02Duration"
    case feed02Skimmer = "feed02Skimmer"
    case feed02MPmp1 = "feed02MPmp1"
    case feed02MPmp2 = "feed02MPmp2"
    case feed02APmp1 = "feed02APmp1"
    case feed02APmp2 = "feed02APmp2"

    case pause03Duration = "pause03Duration"
    case pause03Skimmer = "pause03Skimmer"
    case pause03MPmp1 = "pause03MPmp1"
    case pause03MPmp2 = "pause03MPmp2"
    case pause03APmp1 = "pause03APmp1"
    case pause03APmp2 = "pause03APmp2"
    
    case feed03Duration = "feed03Duration"
    case feed03Skimmer = "feed03Skimmer"
    case feed03MPmp1 = "feed03MPmp1"
    case feed03MPmp2 = "feed03MPmp2"
    case feed03APmp1 = "feed03APmp1"
    case feed03APmp2 = "feed03APmp2"

    case pause04Duration = "pause04Duration"
    case pause04Skimmer = "pause04Skimmer"
    case pause04MPmp1 = "pause04MPmp1"
    case pause04MPmp2 = "pause04MPmp2"
    case pause04APmp1 = "pause04APmp1"
    case pause04APmp2 = "pause04APmp2"
    
    case feed04Duration = "feed04Duration"
    case feed04Skimmer = "feed04Skimmer"
    case feed04MPmp1 = "feed04MPmp1"
    case feed04MPmp2 = "feed04MPmp2"
    case feed04APmp1 = "feed04APmp1"
    case feed04APmp2 = "feed04APmp2"

    case pause05Duration = "pause05Duration"
    case pause05Skimmer = "pause05Skimmer"
    case pause05MPmp1 = "pause05MPmp1"
    case pause05MPmp2 = "pause05MPmp2"
    case pause05APmp1 = "pause05APmp1"
    case pause05APmp2 = "pause05APmp2"
    
    case feed05Duration = "feed05Duration"
    case feed05Skimmer = "feed05Skimmer"
    case feed05MPmp1 = "feed05MPmp1"
    case feed05MPmp2 = "feed05MPmp2"
    case feed05APmp1 = "feed05APmp1"
    case feed05APmp2 = "feed05APmp2"

    case pause06Duration = "pause06Duration"
    case pause06Skimmer = "pause06Skimmer"
    case pause06MPmp1 = "pause06MPmp1"
    case pause06MPmp2 = "pause06MPmp2"
    case pause06APmp1 = "pause06APmp1"
    case pause06APmp2 = "pause06APmp2"
    
    case feed06Duration = "feed06Duration"
    case feed06Skimmer = "feed06Skimmer"
    case feed06MPmp1 = "feed06MPmp1"
    case feed06MPmp2 = "feed06MPmp2"
    case feed06APmp1 = "feed06APmp1"
    case feed06APmp2 = "feed06APmp2"

    case pause07Duration = "pause07Duration"
    case pause07Skimmer = "pause07Skimmer"
    case pause07MPmp1 = "pause07MPmp1"
    case pause07MPmp2 = "pause07MPmp2"
    case pause07APmp1 = "pause07APmp1"
    case pause07APmp2 = "pause07APmp2"
    
    case feed07Duration = "feed07Duration"
    case feed07Skimmer = "feed07Skimmer"
    case feed07MPmp1 = "feed07MPmp1"
    case feed07MPmp2 = "feed07MPmp2"
    case feed07APmp1 = "feed07APmp1"
    case feed07APmp2 = "feed07APmp2"

    case pause08Duration = "pause08Duration"
    case pause08Skimmer = "pause08Skimmer"
    case pause08MPmp1 = "pause08MPmp1"
    case pause08MPmp2 = "pause08MPmp2"
    case pause08APmp1 = "pause08APmp1"
    case pause08APmp2 = "pause08APmp2"
    
    case feed08Duration = "feed08Duration"
    case feed08Skimmer = "feed08Skimmer"
    case feed08MPmp1 = "feed08MPmp1"
    case feed08MPmp2 = "feed08MPmp2"
    case feed08APmp1 = "feed08APmp1"
    case feed08APmp2 = "feed08APmp2"

    case pause09Duration = "pause09Duration"
    case pause09Skimmer = "pause09Skimmer"
    case pause09MPmp1 = "pause09MPmp1"
    case pause09MPmp2 = "pause09MPmp2"
    case pause09APmp1 = "pause09APmp1"
    case pause09APmp2 = "pause09APmp2"
    
    case feed09Duration = "feed09Duration"
    case feed09Skimmer = "feed09Skimmer"
    case feed09MPmp1 = "feed09MPmp1"
    case feed09MPmp2 = "feed09MPmp2"
    case feed09APmp1 = "feed09APmp1"
    case feed09APmp2 = "feed09APmp2"

    case pause10Duration = "pause10Duration"
    case pause10Skimmer = "pause10Skimmer"
    case pause10MPmp1 = "pause10MPmp1"
    case pause10MPmp2 = "pause10MPmp2"
    case pause10APmp1 = "pause10APmp1"
    case pause10APmp2 = "pause10APmp2"
    
    case feed10Duration = "feed10Duration"
    case feed10Skimmer = "feed10Skimmer"
    case feed10MPmp1 = "feed10MPmp1"
    case feed10MPmp2 = "feed10MPmp2"
    case feed10APmp1 = "feed10APmp1"
    case feed10APmp2 = "feed10APmp2"
}

@MainActor class FeedProfilePostData: ObservableObject {
    
    func completionHandler() {
        // don't need to wait for anything to complete
    }

    init(serverProfile: ServerProfile?, feedProfile : FeedProfile) {
        let subPage = "updateFeedProfile.php"
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            
            FeedProfilePostLabel.profileName.rawValue: feedProfile.profileName,
            
            FeedProfilePostLabel.pause01Duration.rawValue: String(feedProfile.phases[0].pauseDuration),
            FeedProfilePostLabel.pause01Skimmer.rawValue: (feedProfile.phases[0].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause01MPmp1.rawValue: (feedProfile.phases[0].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause01MPmp2.rawValue: (feedProfile.phases[0].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause01APmp1.rawValue: (feedProfile.phases[0].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause01APmp2.rawValue: (feedProfile.phases[0].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed01Duration.rawValue: String(feedProfile.phases[0].feedDuration),
            FeedProfilePostLabel.feed01Skimmer.rawValue: (feedProfile.phases[0].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed01MPmp1.rawValue: (feedProfile.phases[0].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed01MPmp2.rawValue: (feedProfile.phases[0].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed01APmp1.rawValue: (feedProfile.phases[0].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed01APmp2.rawValue: (feedProfile.phases[0].feedAPmp2) ? "1" : "0",

            FeedProfilePostLabel.pause02Duration.rawValue: String(feedProfile.phases[1].pauseDuration),
            FeedProfilePostLabel.pause02Skimmer.rawValue: (feedProfile.phases[1].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause02MPmp1.rawValue: (feedProfile.phases[1].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause02MPmp2.rawValue: (feedProfile.phases[1].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause02APmp1.rawValue: (feedProfile.phases[1].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause02APmp2.rawValue: (feedProfile.phases[1].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed02Duration.rawValue: String(feedProfile.phases[1].feedDuration),
            FeedProfilePostLabel.feed02Skimmer.rawValue: (feedProfile.phases[1].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed02MPmp1.rawValue: (feedProfile.phases[1].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed02MPmp2.rawValue: (feedProfile.phases[1].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed02APmp1.rawValue: (feedProfile.phases[1].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed02APmp2.rawValue: (feedProfile.phases[1].feedAPmp2) ? "1" : "0",

            FeedProfilePostLabel.pause03Duration.rawValue: String(feedProfile.phases[2].pauseDuration),
            FeedProfilePostLabel.pause03Skimmer.rawValue: (feedProfile.phases[2].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause03MPmp1.rawValue: (feedProfile.phases[2].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause03MPmp2.rawValue: (feedProfile.phases[2].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause03APmp1.rawValue: (feedProfile.phases[2].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause03APmp2.rawValue: (feedProfile.phases[2].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed03Duration.rawValue: String(feedProfile.phases[2].feedDuration),
            FeedProfilePostLabel.feed03Skimmer.rawValue: (feedProfile.phases[2].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed03MPmp1.rawValue: (feedProfile.phases[2].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed03MPmp2.rawValue: (feedProfile.phases[2].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed03APmp1.rawValue: (feedProfile.phases[2].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed03APmp2.rawValue: (feedProfile.phases[2].feedAPmp2) ? "1" : "0",

            FeedProfilePostLabel.pause04Duration.rawValue: String(feedProfile.phases[3].pauseDuration),
            FeedProfilePostLabel.pause04Skimmer.rawValue: (feedProfile.phases[3].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause04MPmp1.rawValue: (feedProfile.phases[3].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause04MPmp2.rawValue: (feedProfile.phases[3].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause04APmp1.rawValue: (feedProfile.phases[3].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause04APmp2.rawValue: (feedProfile.phases[3].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed04Duration.rawValue: String(feedProfile.phases[3].feedDuration),
            FeedProfilePostLabel.feed04Skimmer.rawValue: (feedProfile.phases[3].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed04MPmp1.rawValue: (feedProfile.phases[3].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed04MPmp2.rawValue: (feedProfile.phases[3].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed04APmp1.rawValue: (feedProfile.phases[3].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed04APmp2.rawValue: (feedProfile.phases[3].feedAPmp2) ? "1" : "0",

            FeedProfilePostLabel.pause05Duration.rawValue: String(feedProfile.phases[4].pauseDuration),
            FeedProfilePostLabel.pause05Skimmer.rawValue: (feedProfile.phases[4].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause05MPmp1.rawValue: (feedProfile.phases[4].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause05MPmp2.rawValue: (feedProfile.phases[4].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause05APmp1.rawValue: (feedProfile.phases[4].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause05APmp2.rawValue: (feedProfile.phases[4].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed05Duration.rawValue: String(feedProfile.phases[4].feedDuration),
            FeedProfilePostLabel.feed05Skimmer.rawValue: (feedProfile.phases[4].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed05MPmp1.rawValue: (feedProfile.phases[4].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed05MPmp2.rawValue: (feedProfile.phases[4].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed05APmp1.rawValue: (feedProfile.phases[4].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed05APmp2.rawValue: (feedProfile.phases[4].feedAPmp2) ? "1" : "0",

            FeedProfilePostLabel.pause06Duration.rawValue: String(feedProfile.phases[5].pauseDuration),
            FeedProfilePostLabel.pause06Skimmer.rawValue: (feedProfile.phases[5].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause06MPmp1.rawValue: (feedProfile.phases[5].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause06MPmp2.rawValue: (feedProfile.phases[5].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause06APmp1.rawValue: (feedProfile.phases[5].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause06APmp2.rawValue: (feedProfile.phases[5].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed06Duration.rawValue: String(feedProfile.phases[5].feedDuration),
            FeedProfilePostLabel.feed06Skimmer.rawValue: (feedProfile.phases[5].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed06MPmp1.rawValue: (feedProfile.phases[5].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed06MPmp2.rawValue: (feedProfile.phases[5].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed06APmp1.rawValue: (feedProfile.phases[5].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed06APmp2.rawValue: (feedProfile.phases[5].feedAPmp2) ? "1" : "0",

            FeedProfilePostLabel.pause07Duration.rawValue: String(feedProfile.phases[6].pauseDuration),
            FeedProfilePostLabel.pause07Skimmer.rawValue: (feedProfile.phases[6].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause07MPmp1.rawValue: (feedProfile.phases[6].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause07MPmp2.rawValue: (feedProfile.phases[6].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause07APmp1.rawValue: (feedProfile.phases[6].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause07APmp2.rawValue: (feedProfile.phases[6].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed07Duration.rawValue: String(feedProfile.phases[6].feedDuration),
            FeedProfilePostLabel.feed07Skimmer.rawValue: (feedProfile.phases[6].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed07MPmp1.rawValue: (feedProfile.phases[6].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed07MPmp2.rawValue: (feedProfile.phases[6].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed07APmp1.rawValue: (feedProfile.phases[6].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed07APmp2.rawValue: (feedProfile.phases[6].feedAPmp2) ? "1" : "0",

            FeedProfilePostLabel.pause08Duration.rawValue: String(feedProfile.phases[7].pauseDuration),
            FeedProfilePostLabel.pause08Skimmer.rawValue: (feedProfile.phases[7].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause08MPmp1.rawValue: (feedProfile.phases[7].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause08MPmp2.rawValue: (feedProfile.phases[7].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause08APmp1.rawValue: (feedProfile.phases[7].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause08APmp2.rawValue: (feedProfile.phases[7].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed08Duration.rawValue: String(feedProfile.phases[7].feedDuration),
            FeedProfilePostLabel.feed08Skimmer.rawValue: (feedProfile.phases[7].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed08MPmp1.rawValue: (feedProfile.phases[7].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed08MPmp2.rawValue: (feedProfile.phases[7].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed08APmp1.rawValue: (feedProfile.phases[7].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed08APmp2.rawValue: (feedProfile.phases[7].feedAPmp2) ? "1" : "0",

            FeedProfilePostLabel.pause09Duration.rawValue: String(feedProfile.phases[8].pauseDuration),
            FeedProfilePostLabel.pause09Skimmer.rawValue: (feedProfile.phases[8].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause09MPmp1.rawValue: (feedProfile.phases[8].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause09MPmp2.rawValue: (feedProfile.phases[8].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause09APmp1.rawValue: (feedProfile.phases[8].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause09APmp2.rawValue: (feedProfile.phases[8].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed09Duration.rawValue: String(feedProfile.phases[8].feedDuration),
            FeedProfilePostLabel.feed09Skimmer.rawValue: (feedProfile.phases[8].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed09MPmp1.rawValue: (feedProfile.phases[8].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed09MPmp2.rawValue: (feedProfile.phases[8].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed09APmp1.rawValue: (feedProfile.phases[8].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed09APmp2.rawValue: (feedProfile.phases[8].feedAPmp2) ? "1" : "0",

            FeedProfilePostLabel.pause10Duration.rawValue: String(feedProfile.phases[9].pauseDuration),
            FeedProfilePostLabel.pause10Skimmer.rawValue: (feedProfile.phases[9].pauseSkimmer) ? "1" : "0",
            FeedProfilePostLabel.pause10MPmp1.rawValue: (feedProfile.phases[9].pauseMPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause10MPmp2.rawValue: (feedProfile.phases[9].pauseMPmp2) ? "1" : "0",
            FeedProfilePostLabel.pause10APmp1.rawValue: (feedProfile.phases[9].pauseAPmp1) ? "1" : "0",
            FeedProfilePostLabel.pause10APmp2.rawValue: (feedProfile.phases[9].pauseAPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed10Duration.rawValue: String(feedProfile.phases[9].feedDuration),
            FeedProfilePostLabel.feed10Skimmer.rawValue: (feedProfile.phases[9].feedSkimmer) ? "1" : "0",
            FeedProfilePostLabel.feed10MPmp1.rawValue: (feedProfile.phases[9].feedMPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed10MPmp2.rawValue: (feedProfile.phases[9].feedMPmp2) ? "1" : "0",
            FeedProfilePostLabel.feed10APmp1.rawValue: (feedProfile.phases[9].feedAPmp1) ? "1" : "0",
            FeedProfilePostLabel.feed10APmp2.rawValue: (feedProfile.phases[9].feedAPmp2) ? "1" : "0",
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
