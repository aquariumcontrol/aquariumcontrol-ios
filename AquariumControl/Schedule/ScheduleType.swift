//
//  ScheduleType.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

import Foundation

enum ScheduleType: String, Codable {
    case balling = "balling"
    case refill = "refill"
    case ventilation = "ventilation"
    case heating = "heating"
    case unknown = "unknown"
}
