//
//  FeedProfilePhase.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.09.23.
//

import Foundation

struct FeedProfilePhase {
    let pauseDuration: Double
    let pauseSkimmer: Bool
    let pauseMPmp1: Bool
    let pauseMPmp2: Bool
    let pauseAPmp1: Bool
    let pauseAPmp2: Bool
    let feedDuration: Double
    let feedSkimmer: Bool
    let feedMPmp1: Bool
    let feedMPmp2: Bool
    let feedAPmp1: Bool
    let feedAPmp2: Bool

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
}
