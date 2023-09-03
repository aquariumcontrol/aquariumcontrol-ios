//
//  FeedStringEvent.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import Foundation

struct FeedStringEvent: Codable {
    let Timestamp: String
    let FeederOnTime: String
    let ProfileName: String
    let ProfileIdx: String
}
