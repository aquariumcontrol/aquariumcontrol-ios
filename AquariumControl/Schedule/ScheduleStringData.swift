//
//  ScheduleStringData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

import Foundation

struct ScheduleStringData: Codable {
    var scheduleType: String
    var startTime: String
    var stopTime: String
    var isActive: String
}
