//
//  FeedProfileDataSample.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import Foundation

struct FeedProfileDisplayDataSample: Identifiable {
    let id = UUID()
    let timestamp: Date
    
    // 0 or 1 integers for Chart logic
    let skimmerYVal: Int
    let mainPump1YVal: Int
    let mainPump2YVal: Int
    let auxPump1YVal: Int
    let auxPump2YVal: Int
    let feederYVal: Int
    
    init(date: Date, skimmer: Bool, mp1: Bool, mp2: Bool, ap1: Bool, ap2: Bool, feeder: Bool) {
        self.timestamp = date
        // Base offsets + 1 if active (matches original logic)
        self.skimmerYVal   = 0 + (skimmer ? 1 : 0)
        self.mainPump1YVal = 2 + (mp1 ? 1 : 0)
        self.mainPump2YVal = 4 + (mp2 ? 1 : 0)
        self.auxPump1YVal  = 6 + (ap1 ? 1 : 0)
        self.auxPump2YVal  = 8 + (ap2 ? 1 : 0)
        self.feederYVal    = 10 + (feeder ? 1 : 0)
    }
}
