//
//  FeedProfilePhase.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.09.23.
//

import Foundation

struct FeedProfilePhase: Identifiable, Codable, Hashable {
    // Unique ID for SwiftUI Lists
    var id: UUID { UUID() }
    
    // Properties (Using Int for duration to match the Decoder logic)
    var pauseDuration: Int
    var pauseSkimmer: Bool
    var pauseMainPump1: Bool
    var pauseMainPump2: Bool
    var pauseAuxPump1: Bool
    var pauseAuxPump2: Bool
    
    var feedDuration: Int
    var feedSkimmer: Bool
    var feedMainPump1: Bool
    var feedMainPump2: Bool
    var feedAuxPump1: Bool
    var feedAuxPump2: Bool
   
}
