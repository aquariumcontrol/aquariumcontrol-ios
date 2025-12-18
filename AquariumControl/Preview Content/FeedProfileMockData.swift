//
//  FeedProfileMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 02.10.23.
//

import Foundation

class FeedProfileMockData: ObservableObject, FeedProfileProvider {
    let id = UUID()
    @Published var phases = [FeedProfilePhase]()
    let profileName: String
    let profileId: Int
    
    func appendPhases() {
        phases.append(FeedProfilePhase(pauseDuration: 500, pauseSkimmer: true, pauseMPmp1: true, pauseMPmp2: true, pauseAPmp1: true, pauseAPmp2: true, feedDuration: 2500, feedSkimmer: true, feedMPmp1: true, feedMPmp2: true, feedAPmp1: true, feedAPmp2: true))
        phases.append(FeedProfilePhase(pauseDuration: 600, pauseSkimmer: true, pauseMPmp1: true, pauseMPmp2: true, pauseAPmp1: true, pauseAPmp2: true, feedDuration: 3500, feedSkimmer: true, feedMPmp1: true, feedMPmp2: true, feedAPmp1: true, feedAPmp2: false))
        phases.append(FeedProfilePhase(pauseDuration: 700, pauseSkimmer: true, pauseMPmp1: true, pauseMPmp2: true, pauseAPmp1: true, pauseAPmp2: true, feedDuration: 4500, feedSkimmer: true, feedMPmp1: true, feedMPmp2: true, feedAPmp1: false, feedAPmp2: true))
        phases.append(FeedProfilePhase(pauseDuration: 800, pauseSkimmer: true, pauseMPmp1: true, pauseMPmp2: true, pauseAPmp1: true, pauseAPmp2: true, feedDuration: 5500, feedSkimmer: true, feedMPmp1: true, feedMPmp2: false, feedAPmp1: true, feedAPmp2: true))
        phases.append(FeedProfilePhase(pauseDuration: 900, pauseSkimmer: true, pauseMPmp1: true, pauseMPmp2: true, pauseAPmp1: true, pauseAPmp2: true, feedDuration: 6500, feedSkimmer: true, feedMPmp1: false, feedMPmp2: true, feedAPmp1: true, feedAPmp2: true))
        phases.append(FeedProfilePhase(pauseDuration: 1000, pauseSkimmer: true, pauseMPmp1: true, pauseMPmp2: true, pauseAPmp1: true, pauseAPmp2: true, feedDuration: 5500, feedSkimmer: false, feedMPmp1: true, feedMPmp2: true, feedAPmp1: true, feedAPmp2: true))
        phases.append(FeedProfilePhase(pauseDuration: 900, pauseSkimmer: true, pauseMPmp1: true, pauseMPmp2: true, pauseAPmp1: true, pauseAPmp2: false, feedDuration: 4500, feedSkimmer: true, feedMPmp1: true, feedMPmp2: true, feedAPmp1: true, feedAPmp2: true))
        phases.append(FeedProfilePhase(pauseDuration: 800, pauseSkimmer: true, pauseMPmp1: true, pauseMPmp2: true, pauseAPmp1: false, pauseAPmp2: true, feedDuration: 3500, feedSkimmer: true, feedMPmp1: true, feedMPmp2: true, feedAPmp1: true, feedAPmp2: true))
        phases.append(FeedProfilePhase(pauseDuration: 700, pauseSkimmer: true, pauseMPmp1: true, pauseMPmp2: false, pauseAPmp1: true, pauseAPmp2: true, feedDuration: 2500, feedSkimmer: true, feedMPmp1: true, feedMPmp2: true, feedAPmp1: true, feedAPmp2: true))
        phases.append(FeedProfilePhase(pauseDuration: 600, pauseSkimmer: true, pauseMPmp1: false, pauseMPmp2: true, pauseAPmp1: true, pauseAPmp2: true, feedDuration: 1500, feedSkimmer: true, feedMPmp1: true, feedMPmp2: true, feedAPmp1: true, feedAPmp2: true))
    }
    
    init() {
        // mock data for preview
        profileId = 99
        profileName = "Preview"
        appendPhases()
    }
    
    init(profileId: Int, profileName: String) {
        self.profileId = profileId
        self.profileName = profileName
    }
}
