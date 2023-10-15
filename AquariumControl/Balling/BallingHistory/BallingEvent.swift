//
//  BallingEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

struct BallingEvent: Codable, Identifiable {
    let id : UUID
    let timestamp: Date
    let pumpId: Int
    let dosingVolume: Double
    let label: String
    
    init(ballingStringEvent: BallingStringEvent, dateFormatter: DateFormatter) {
        id = UUID()
        timestamp=dateFormatter.date(from: ballingStringEvent.Timestamp) ?? Date()
        pumpId=Int(ballingStringEvent.pumpid) ?? 0
        dosingVolume=Double(ballingStringEvent.dosingvolume) ?? 0.0
        label=ballingStringEvent.label
    }
    
    init(timestamp: Date, pumpId: Int, dosingVolume: Double, label: String) {
        // initializer used by preview
        self.id = UUID()
        self.timestamp = timestamp
        self.pumpId = pumpId
        self.dosingVolume = dosingVolume
        self.label = label
    }
}
