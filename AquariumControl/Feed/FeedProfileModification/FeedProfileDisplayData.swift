//
//  FeedProfileDisplayData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import Foundation

class FeedProfileDisplayData: ObservableObject {
    @Published var timeSampleData = [FeedProfileDisplayDataSample]()
    
    let profileName: String
    
    let dateFormatter = DateFormatter()
    
    func update(feedProfile: any FeedProfileProvider) {
        timeSampleData.removeAll()
        guard let referenceDate = dateFormatter.date(from: "01/01/2000 0:00:00") else {
            print("FeedProfileDisplayData: Could not create reference date.")
            return
        }
        var cumulatedTime = Double(0.0)
        for feedProfilePhase in feedProfile.phases {
            // each phase starts with a pause. During the pause, the feeder is OFF
            if (feedProfilePhase.pauseDuration > 0.0) {
                timeSampleData.append(FeedProfileDisplayDataSample(timeStampReferenceDate: referenceDate, profileTimeSeconds: cumulatedTime, skimmer: feedProfilePhase.pauseSkimmer, mainPump1: feedProfilePhase.pauseMPmp1, mainPump2: feedProfilePhase.pauseMPmp2, auxPump1: feedProfilePhase.pauseAPmp1, auxPump2: feedProfilePhase.pauseAPmp2, feeder: false))
                cumulatedTime = cumulatedTime + feedProfilePhase.pauseDuration
                timeSampleData.append(FeedProfileDisplayDataSample(timeStampReferenceDate: referenceDate, profileTimeSeconds: cumulatedTime, skimmer: feedProfilePhase.pauseSkimmer, mainPump1: feedProfilePhase.pauseMPmp1, mainPump2: feedProfilePhase.pauseMPmp2, auxPump1: feedProfilePhase.pauseAPmp1, auxPump2: feedProfilePhase.pauseAPmp2, feeder: false))
            }
            
            // after the pause, the feeder is set ON
            if (feedProfilePhase.feedDuration > 0.0) {
                timeSampleData.append(FeedProfileDisplayDataSample(timeStampReferenceDate: referenceDate, profileTimeSeconds: cumulatedTime, skimmer: feedProfilePhase.feedSkimmer, mainPump1: feedProfilePhase.feedMPmp1, mainPump2: feedProfilePhase.feedMPmp2, auxPump1: feedProfilePhase.feedAPmp1, auxPump2: feedProfilePhase.feedAPmp2, feeder: true))
                cumulatedTime = cumulatedTime + feedProfilePhase.feedDuration
                timeSampleData.append(FeedProfileDisplayDataSample(timeStampReferenceDate: referenceDate, profileTimeSeconds: cumulatedTime, skimmer: feedProfilePhase.feedSkimmer, mainPump1: feedProfilePhase.feedMPmp1, mainPump2: feedProfilePhase.feedMPmp2, auxPump1: feedProfilePhase.feedAPmp1, auxPump2: feedProfilePhase.feedAPmp2, feeder: true))
            }
        }
        print("FeedProfileDisplayData executed update. feedProfile. feedProfile.phases[0].pauseSkimmer=\(feedProfile.phases[0].pauseSkimmer ? "ON" : "OFF")")
    }
    
    init(feedProfile: any FeedProfileProvider) {
        dateFormatter.dateFormat = "MM/dd/YYYY HH:mm:ss"
        guard let referenceDate = dateFormatter.date(from: "01/01/2000 0:00:00") else {
            print("FeedProfileDisplayData: Could not create reference date.")
            profileName = "Invalid"
            return
        }
        // go through feed profile step by step and create time series data
        self.profileName = feedProfile.profileName
        
        var cumulatedTime = Double(0.0)
        for feedProfilePhase in feedProfile.phases {
            // each phase starts with a pause. During the pause, the feeder is OFF
            if (feedProfilePhase.pauseDuration > 0.0) {
                timeSampleData.append(FeedProfileDisplayDataSample(timeStampReferenceDate: referenceDate, profileTimeSeconds: cumulatedTime, skimmer: feedProfilePhase.pauseSkimmer, mainPump1: feedProfilePhase.pauseMPmp1, mainPump2: feedProfilePhase.pauseMPmp2, auxPump1: feedProfilePhase.pauseAPmp1, auxPump2: feedProfilePhase.pauseAPmp2, feeder: false))
                cumulatedTime = cumulatedTime + feedProfilePhase.pauseDuration
                timeSampleData.append(FeedProfileDisplayDataSample(timeStampReferenceDate: referenceDate, profileTimeSeconds: cumulatedTime, skimmer: feedProfilePhase.pauseSkimmer, mainPump1: feedProfilePhase.pauseMPmp1, mainPump2: feedProfilePhase.pauseMPmp2, auxPump1: feedProfilePhase.pauseAPmp1, auxPump2: feedProfilePhase.pauseAPmp2, feeder: false))
            }
            
            // after the pause, the feeder is set ON
            if (feedProfilePhase.feedDuration > 0.0) {
                timeSampleData.append(FeedProfileDisplayDataSample(timeStampReferenceDate: referenceDate, profileTimeSeconds: cumulatedTime, skimmer: feedProfilePhase.feedSkimmer, mainPump1: feedProfilePhase.feedMPmp1, mainPump2: feedProfilePhase.feedMPmp2, auxPump1: feedProfilePhase.feedAPmp1, auxPump2: feedProfilePhase.feedAPmp2, feeder: true))
                cumulatedTime = cumulatedTime + feedProfilePhase.feedDuration
                timeSampleData.append(FeedProfileDisplayDataSample(timeStampReferenceDate: referenceDate, profileTimeSeconds: cumulatedTime, skimmer: feedProfilePhase.feedSkimmer, mainPump1: feedProfilePhase.feedMPmp1, mainPump2: feedProfilePhase.feedMPmp2, auxPump1: feedProfilePhase.feedAPmp1, auxPump2: feedProfilePhase.feedAPmp2, feeder: true))
            }
        }
    }
}
