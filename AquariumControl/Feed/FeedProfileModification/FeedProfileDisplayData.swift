//
//  FeedProfileDisplayData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import Foundation

class FeedProfileDisplayData: ObservableObject {
    @Published var timeSampleData: [FeedProfileDisplayDataSample] = []
    let profileName: String
    
    // Cache formatter
    private static let referenceDateFormatter: DateFormatter = {
        let df = DateFormatter()
        df.dateFormat = "MM/dd/YYYY HH:mm:ss"
        return df
    }()
    
    // Reference date 01/01/2000
    private let referenceDate: Date
    
    init(feedProfile: FeedProfile) {
        self.profileName = feedProfile.profileName
        self.referenceDate = Self.referenceDateFormatter.date(from: "01/01/2000 0:00:00") ?? Date()
        update(feedProfile: feedProfile)
    }
    
    func update(feedProfile: FeedProfile) {
        var samples: [FeedProfileDisplayDataSample] = []
        var cumulatedSeconds: Double = 0.0
        
        for phase in feedProfile.phases {
            // Helper to append a point
            func addPoint(duration: Int, skimmer: Bool, mp1: Bool, mp2: Bool, ap1: Bool, ap2: Bool, feeder: Bool) {
                if duration > 0 {
                    let point = FeedProfileDisplayDataSample(
                        date: referenceDate.addingTimeInterval(cumulatedSeconds),
                        skimmer: skimmer, mp1: mp1, mp2: mp2, ap1: ap1, ap2: ap2, feeder: feeder
                    )
                    // Add twice to create "step" line chart effect (start of interval -> end of interval)
                    samples.append(point)
                    cumulatedSeconds += Double(duration)
                    
                    let endPoint = FeedProfileDisplayDataSample(
                        date: referenceDate.addingTimeInterval(cumulatedSeconds),
                        skimmer: skimmer, mp1: mp1, mp2: mp2, ap1: ap1, ap2: ap2, feeder: feeder
                    )
                    samples.append(endPoint)
                }
            }
            
            // 1. Pause Phase (Feeder is OFF)
            addPoint(duration: phase.pauseDuration,
                     skimmer: phase.pauseSkimmer,
                     mp1: phase.pauseMainPump1, mp2: phase.pauseMainPump2,
                     ap1: phase.pauseAuxPump1, ap2: phase.pauseAuxPump2,
                     feeder: false)
            
            // 2. Feed Phase (Feeder is ON)
            addPoint(duration: phase.feedDuration,
                     skimmer: phase.feedSkimmer,
                     mp1: phase.feedMainPump1, mp2: phase.feedMainPump2,
                     ap1: phase.feedAuxPump1, ap2: phase.feedAuxPump2,
                     feeder: true)
        }
        
        self.timeSampleData = samples
    }
}
