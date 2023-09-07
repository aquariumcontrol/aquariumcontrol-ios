//
//  FeedProfileDataSample.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import Foundation

struct FeedProfileDisplayDataSample {
    // time-based sample for display of feed profile
    let timestamp: Date
    let skimmer: Bool   // false displayed as 0, true displayed as 1
    let mainPump1: Bool // false displayed as 2, true displayed as 3
    let mainPump2: Bool // false displayed as 4, true displayed as 5
    let auxPump1: Bool  // false displayed as 6, true displayed as 7
    let auxPump2: Bool  // false displayed as 8, true displayed as 9
    let feeder: Bool    // false displayed as 10, true displayed as 11

    let mainPump1YAxisOffset = 3
    
    var mainPump1YVal: Int {
        return mainPump1YAxisOffset + (mainPump1 ? 1 : 0)
    }

    init(timeStampReferenceDate: Date, profileTimeSeconds: Double, skimmer: Bool, mainPump1: Bool,
        mainPump2: Bool, auxPump1: Bool, auxPump2: Bool, feeder: Bool) {
        self.timestamp = timeStampReferenceDate + profileTimeSeconds
        self.skimmer = skimmer
        self.mainPump1 = mainPump1
        self.mainPump2 = mainPump2
        self.auxPump1 = auxPump1
        self.auxPump2 = auxPump2
        self.feeder = feeder
    }
}
