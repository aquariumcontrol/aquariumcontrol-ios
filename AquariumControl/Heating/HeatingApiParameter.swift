//
//  HeatingApiParameter.swift
//  AquariumControl
//
//  Created by Uwe Martin on 19.12.25.
//

import Foundation

enum HeatingApiParameter: String, CodingKey {
    case heatingSwitchOnTemperature = "heatingSwitchOnTemp"
    case heatingSwitchOffTemperature = "heatingSwitchOffTemp"
}
