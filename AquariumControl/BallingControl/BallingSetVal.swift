//
//  BallingSetVal.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

struct BallingSetVal: Codable, Identifiable {
    let id : UUID
    let pumpId: Int
    let dosingSpeed: Double
    let dosingVolume: Double
    let label: String
    
    init(ballingStringSetVal: BallingStringSetVal) {
        id = UUID()
        pumpId=Int(ballingStringSetVal.pumpid) ?? 0
        dosingVolume=Double(ballingStringSetVal.dosingvolume) ?? 0.0
        dosingSpeed=Double(ballingStringSetVal.dosingspeed) ?? 0.0
        label=ballingStringSetVal.label
    }
}
