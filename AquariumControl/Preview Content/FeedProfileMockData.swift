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
        phases.append(FeedProfilePhase(pauseDuration: 500, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true, feedDuration: 2500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true))
        phases.append(FeedProfilePhase(pauseDuration: 600, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true, feedDuration: 3500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: false))
        phases.append(FeedProfilePhase(pauseDuration: 700, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true, feedDuration: 4500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: false, feedAuxPump2: true))
        phases.append(FeedProfilePhase(pauseDuration: 800, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true, feedDuration: 5500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: false, feedAuxPump1: true, feedAuxPump2: true))
        phases.append(FeedProfilePhase(pauseDuration: 900, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true, feedDuration: 6500, feedSkimmer: true, feedMainPump1: false, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true))
        phases.append(FeedProfilePhase(pauseDuration: 1000, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true, feedDuration: 5500, feedSkimmer: false, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true))
        phases.append(FeedProfilePhase(pauseDuration: 900, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: false, feedDuration: 4500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true))
        phases.append(FeedProfilePhase(pauseDuration: 800, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: false, pauseAuxPump2: true, feedDuration: 3500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true))
        phases.append(FeedProfilePhase(pauseDuration: 700, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: false, pauseAuxPump1: true, pauseAuxPump2: true, feedDuration: 2500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true))
        phases.append(FeedProfilePhase(pauseDuration: 600, pauseSkimmer: true, pauseMainPump1: false, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true, feedDuration: 1500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true))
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
