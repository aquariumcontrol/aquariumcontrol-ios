//
//  FeedProfile.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.09.23.
//

import Foundation

class FeedProfile: ObservableObject, Identifiable, FeedProfileProvider {
    let id = UUID()
    @Published var phases = [FeedProfilePhase]()
    let profileName: String
    let profileId: Int
    
    init(feedStringProfile: FeedStringProfile) {
        profileId = Int(feedStringProfile.ProfileID) ?? 0
        profileName = feedStringProfile.ProfileName
        
        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause01Duration, pauseStringSkimmer: feedStringProfile.Pause01Skimmer, pauseStringMPmp1: feedStringProfile.Pause01MPmp1, pauseStringMPmp2: feedStringProfile.Pause01MPmp2, pauseStringAPmp1: feedStringProfile.Pause01APmp1, pauseStringAPmp2: feedStringProfile.Pause01APmp2, feedStringDuration: feedStringProfile.Feed01Duration, feedStringSkimmer: feedStringProfile.Feed01Skimmer, feedStringMPmp1: feedStringProfile.Feed01MPmp1, feedStringMPmp2: feedStringProfile.Feed01MPmp2, feedStringAPmp1: feedStringProfile.Feed01APmp1, feedStringAPmp2: feedStringProfile.Feed01APmp2))

        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause02Duration, pauseStringSkimmer: feedStringProfile.Pause02Skimmer, pauseStringMPmp1: feedStringProfile.Pause02MPmp1, pauseStringMPmp2: feedStringProfile.Pause02MPmp2, pauseStringAPmp1: feedStringProfile.Pause02APmp1, pauseStringAPmp2: feedStringProfile.Pause02APmp2, feedStringDuration: feedStringProfile.Feed02Duration, feedStringSkimmer: feedStringProfile.Feed02Skimmer, feedStringMPmp1: feedStringProfile.Feed02MPmp1, feedStringMPmp2: feedStringProfile.Feed02MPmp2, feedStringAPmp1: feedStringProfile.Feed02APmp1, feedStringAPmp2: feedStringProfile.Feed02APmp2))

        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause03Duration, pauseStringSkimmer: feedStringProfile.Pause03Skimmer, pauseStringMPmp1: feedStringProfile.Pause03MPmp1, pauseStringMPmp2: feedStringProfile.Pause03MPmp2, pauseStringAPmp1: feedStringProfile.Pause03APmp1, pauseStringAPmp2: feedStringProfile.Pause03APmp2, feedStringDuration: feedStringProfile.Feed03Duration, feedStringSkimmer: feedStringProfile.Feed03Skimmer, feedStringMPmp1: feedStringProfile.Feed03MPmp1, feedStringMPmp2: feedStringProfile.Feed03MPmp2, feedStringAPmp1: feedStringProfile.Feed03APmp1, feedStringAPmp2: feedStringProfile.Feed03APmp2))

        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause04Duration, pauseStringSkimmer: feedStringProfile.Pause04Skimmer, pauseStringMPmp1: feedStringProfile.Pause04MPmp1, pauseStringMPmp2: feedStringProfile.Pause04MPmp2, pauseStringAPmp1: feedStringProfile.Pause04APmp1, pauseStringAPmp2: feedStringProfile.Pause04APmp2, feedStringDuration: feedStringProfile.Feed04Duration, feedStringSkimmer: feedStringProfile.Feed04Skimmer, feedStringMPmp1: feedStringProfile.Feed04MPmp1, feedStringMPmp2: feedStringProfile.Feed04MPmp2, feedStringAPmp1: feedStringProfile.Feed04APmp1, feedStringAPmp2: feedStringProfile.Feed04APmp2))

        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause05Duration, pauseStringSkimmer: feedStringProfile.Pause05Skimmer, pauseStringMPmp1: feedStringProfile.Pause05MPmp1, pauseStringMPmp2: feedStringProfile.Pause05MPmp2, pauseStringAPmp1: feedStringProfile.Pause05APmp1, pauseStringAPmp2: feedStringProfile.Pause05APmp2, feedStringDuration: feedStringProfile.Feed05Duration, feedStringSkimmer: feedStringProfile.Feed05Skimmer, feedStringMPmp1: feedStringProfile.Feed05MPmp1, feedStringMPmp2: feedStringProfile.Feed05MPmp2, feedStringAPmp1: feedStringProfile.Feed05APmp1, feedStringAPmp2: feedStringProfile.Feed05APmp2))

        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause06Duration, pauseStringSkimmer: feedStringProfile.Pause06Skimmer, pauseStringMPmp1: feedStringProfile.Pause06MPmp1, pauseStringMPmp2: feedStringProfile.Pause06MPmp2, pauseStringAPmp1: feedStringProfile.Pause06APmp1, pauseStringAPmp2: feedStringProfile.Pause06APmp2, feedStringDuration: feedStringProfile.Feed06Duration, feedStringSkimmer: feedStringProfile.Feed06Skimmer, feedStringMPmp1: feedStringProfile.Feed06MPmp1, feedStringMPmp2: feedStringProfile.Feed06MPmp2, feedStringAPmp1: feedStringProfile.Feed06APmp1, feedStringAPmp2: feedStringProfile.Feed06APmp2))
        
        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause07Duration, pauseStringSkimmer: feedStringProfile.Pause07Skimmer, pauseStringMPmp1: feedStringProfile.Pause07MPmp1, pauseStringMPmp2: feedStringProfile.Pause07MPmp2, pauseStringAPmp1: feedStringProfile.Pause07APmp1, pauseStringAPmp2: feedStringProfile.Pause07APmp2, feedStringDuration: feedStringProfile.Feed07Duration, feedStringSkimmer: feedStringProfile.Feed07Skimmer, feedStringMPmp1: feedStringProfile.Feed07MPmp1, feedStringMPmp2: feedStringProfile.Feed07MPmp2, feedStringAPmp1: feedStringProfile.Feed07APmp1, feedStringAPmp2: feedStringProfile.Feed07APmp2))

        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause08Duration, pauseStringSkimmer: feedStringProfile.Pause08Skimmer, pauseStringMPmp1: feedStringProfile.Pause08MPmp1, pauseStringMPmp2: feedStringProfile.Pause08MPmp2, pauseStringAPmp1: feedStringProfile.Pause08APmp1, pauseStringAPmp2: feedStringProfile.Pause08APmp2, feedStringDuration: feedStringProfile.Feed08Duration, feedStringSkimmer: feedStringProfile.Feed08Skimmer, feedStringMPmp1: feedStringProfile.Feed08MPmp1, feedStringMPmp2: feedStringProfile.Feed08MPmp2, feedStringAPmp1: feedStringProfile.Feed08APmp1, feedStringAPmp2: feedStringProfile.Feed08APmp2))

        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause09Duration, pauseStringSkimmer: feedStringProfile.Pause09Skimmer, pauseStringMPmp1: feedStringProfile.Pause09MPmp1, pauseStringMPmp2: feedStringProfile.Pause09MPmp2, pauseStringAPmp1: feedStringProfile.Pause09APmp1, pauseStringAPmp2: feedStringProfile.Pause09APmp2, feedStringDuration: feedStringProfile.Feed09Duration, feedStringSkimmer: feedStringProfile.Feed09Skimmer, feedStringMPmp1: feedStringProfile.Feed09MPmp1, feedStringMPmp2: feedStringProfile.Feed09MPmp2, feedStringAPmp1: feedStringProfile.Feed09APmp1, feedStringAPmp2: feedStringProfile.Feed09APmp2))

        phases.append(FeedProfilePhase(pauseStringDuration: feedStringProfile.Pause10Duration, pauseStringSkimmer: feedStringProfile.Pause10Skimmer, pauseStringMPmp1: feedStringProfile.Pause10MPmp1, pauseStringMPmp2: feedStringProfile.Pause10MPmp2, pauseStringAPmp1: feedStringProfile.Pause10APmp1, pauseStringAPmp2: feedStringProfile.Pause10APmp2, feedStringDuration: feedStringProfile.Feed10Duration, feedStringSkimmer: feedStringProfile.Feed10Skimmer, feedStringMPmp1: feedStringProfile.Feed10MPmp1, feedStringMPmp2: feedStringProfile.Feed10MPmp2, feedStringAPmp1: feedStringProfile.Feed10APmp1, feedStringAPmp2: feedStringProfile.Feed10APmp2))
    }    
}
