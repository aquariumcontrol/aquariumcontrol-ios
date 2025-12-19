//
//  ScheduleApiParameter.swift
//  AquariumControl
//
//  Created by Uwe Martin on 19.12.25.
//

enum ScheduleApiParameter: String, CodingKey {
    case ballingRangeStartTime = "ballingRangeStartTime"
    case ballingRangeFinishTime = "ballingRangeFinishTime"
    case ballingRangeIsActive = "ballingRangeIsActive"
    case refillRangeStartTime = "refillRangeStartTime"
    case refillRangeFinishTime = "refillRangeFinishTime"
    case refillRangeIsActive = "refillRangeIsActive"
    case ventilationRangeStartTime = "ventilationRangeStartTime"
    case ventilationRangeFinishTime = "ventilationRangeFinishTime"
    case ventilationRangeIsActive = "ventilationRangeIsActive"
    case heatingRangeStartTime = "heatingRangeStartTime"
    case heatingRangeFinishTime = "heatingRangeFinishTime"
    case heatingRangeIsActive = "heatingRangeIsActive"
}
