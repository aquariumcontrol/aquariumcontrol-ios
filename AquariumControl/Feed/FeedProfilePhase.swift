//
//  FeedProfilePhase.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.09.23.
//

import Foundation

class FeedProfilePhase: Hashable {
    static func == (lhs: FeedProfilePhase, rhs: FeedProfilePhase) -> Bool {
        return lhs.identifier == rhs.identifier
    }
    
    var identifier: String {
        return UUID().uuidString
    }

    public func hash(into hasher: inout Hasher) {
        return hasher.combine(identifier)
    }
     
    let identified = UUID()
    @Published var pauseDuration: Double
    @Published var pauseSkimmer: Bool
    @Published var pauseMPmp1: Bool
    @Published var pauseMPmp2: Bool
    @Published var pauseAPmp1: Bool
    @Published var pauseAPmp2: Bool
    @Published var feedDuration: Double
    @Published var feedSkimmer: Bool
    @Published var feedMPmp1: Bool
    @Published var feedMPmp2: Bool
    @Published var feedAPmp1: Bool
    @Published var feedAPmp2: Bool

    init(pauseStringDuration: String, pauseStringSkimmer: String, pauseStringMPmp1: String, pauseStringMPmp2: String, pauseStringAPmp1: String, pauseStringAPmp2: String, feedStringDuration: String, feedStringSkimmer: String, feedStringMPmp1: String, feedStringMPmp2: String, feedStringAPmp1: String, feedStringAPmp2: String) {
        pauseDuration = Double(pauseStringDuration) ?? 0.0
        pauseSkimmer = pauseStringSkimmer == "1" ? true : false
        pauseMPmp1 = pauseStringMPmp1 == "1" ? true : false
        pauseMPmp2 = pauseStringMPmp2 == "1" ? true : false
        pauseAPmp1 = pauseStringAPmp1 == "1" ? true : false
        pauseAPmp2 = pauseStringAPmp2 == "1" ? true : false
        feedDuration = Double(feedStringDuration) ?? 0.0
        feedSkimmer = feedStringSkimmer == "1" ? true : false
        feedMPmp1 = feedStringMPmp1 == "1" ? true : false
        feedMPmp2 = feedStringMPmp2 == "1" ? true : false
        feedAPmp1 = feedStringAPmp1 == "1" ? true : false
        feedAPmp2 = feedStringAPmp2 == "1" ? true : false
    }
    
    init(pauseDuration: Double, pauseSkimmer: Bool, pauseMPmp1: Bool, pauseMPmp2: Bool, pauseAPmp1: Bool, pauseAPmp2: Bool, feedDuration: Double, feedSkimmer: Bool, feedMPmp1: Bool, feedMPmp2: Bool, feedAPmp1:
        Bool, feedAPmp2: Bool) {
        // initializer for creating mock data
        self.pauseDuration = pauseDuration
        self.pauseSkimmer = pauseSkimmer
        self.pauseMPmp1 = pauseMPmp1
        self.pauseMPmp2 = pauseMPmp2
        self.pauseAPmp1 = pauseAPmp1
        self.pauseAPmp2 = pauseAPmp2
        self.feedDuration = feedDuration
        self.feedSkimmer = feedSkimmer
        self.feedMPmp1 = feedMPmp1
        self.feedMPmp2 = feedMPmp2
        self.feedAPmp1 = feedAPmp1
        self.feedAPmp2 = feedAPmp2
    }
}
