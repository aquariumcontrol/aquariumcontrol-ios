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
    var pauseMPmp1: Bool
    var pauseMPmp2: Bool
    var pauseAPmp1: Bool
    var pauseAPmp2: Bool
    
    var feedDuration: Int
    var feedSkimmer: Bool
    var feedMPmp1: Bool
    var feedMPmp2: Bool
    var feedAPmp1: Bool
    var feedAPmp2: Bool
   
}
