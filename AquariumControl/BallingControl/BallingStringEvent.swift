//
//  BallingStringEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

struct BallingStringEvent: Codable {
    let Timestamp: String
    let pumpid: String
    let dosingvolume: String
    let label: String
}
