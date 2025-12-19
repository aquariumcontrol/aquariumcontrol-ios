//
//  FeedProfilesMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.10.23.
//

import Foundation

@MainActor
class FeedProfilesMockData: ObservableObject, FeedProfileDataProvider {
    @Published var feedProfileData: [FeedProfile] = []
    
    init() {
        // Initialize with concrete FeedProfile objects
        self.feedProfileData = [
            FeedProfile(profileId: 199, profileName: "Preview199", phases: createMockPhases()),
            FeedProfile(profileId: 299, profileName: "Preview299", phases: createMockPhases()),
            FeedProfile(profileId: 399, profileName: "Preview399", phases: createMockPhases())
        ]
    }
    
    func loadData() async {
        // No-op for mock data
    }
    
    private func createMockPhases() -> [FeedProfilePhase] {
        // Returns a single phase as a sample; in real use, you'd provide 10
        return [FeedProfilePhase(pauseDuration: 500, pauseSkimmer: true, pauseMainPump1: true, pauseMainPump2: true, pauseAuxPump1: true, pauseAuxPump2: true, feedDuration: 2500, feedSkimmer: true, feedMainPump1: true, feedMainPump2: true, feedAuxPump1: true, feedAuxPump2: true)]
    }
}
