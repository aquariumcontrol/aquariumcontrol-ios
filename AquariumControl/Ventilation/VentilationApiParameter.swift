//
//  VentilationApiParameter.swift
//  AquariumControl
//
//  Created by Uwe Martin on 19.12.25.
//

import Foundation

enum VentilationApiParameter: String, CodingKey {
    case ventilationSwitchOnTemperature = "ventilationSwitchOnTemp"
    case ventilationSwitchOffTemperature = "ventilationSwitchOffTemp"
}
