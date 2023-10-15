//
//  RefillData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
//

import Foundation

struct RefillEvent: Codable, Identifiable {
    let id: UUID
    let timestamp: Date
    let duration: Int
    let volume: Double
    
    init(refillStringEvent: RefillStringEvent, dateFormatter: DateFormatter) {
        id = UUID()
        timestamp=dateFormatter.date(from: refillStringEvent.Timestamp) ?? Date()
        duration=Int(refillStringEvent.Duration) ?? 0
        volume=Double(refillStringEvent.Volume) ?? 0.0
    }
    
    init(timestamp: Date, duration: Int, volume: Double) {
        // initializer used for mock data
        self.id = UUID()
        self.timestamp = timestamp
        self.duration = duration
        self.volume = volume
    }
}
