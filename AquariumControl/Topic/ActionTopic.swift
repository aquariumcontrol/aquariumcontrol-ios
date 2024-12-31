//
//  ActionTopic.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import Foundation

enum ActionTopic: String {
    case DisplayData = "Display Data";
    case Refill = "Fresh water refill";
    case Balling = "Balling mineral dosing";
    case Feed = "Feed";
    case Heating = "Heating";
    case Ventilation = "Ventilation";
    case Schedule = "Schedule";
}
