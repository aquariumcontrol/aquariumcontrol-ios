//
//  ScheduleDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import Foundation

protocol ScheduleDataProvider: ObservableObject {
    nonisolated var scheduleData: [ScheduleData] { get }
    nonisolated var scheduleBalling: ScheduleData { get set }
    nonisolated var scheduleRefill: ScheduleData { get set }
    nonisolated var scheduleVentilation: ScheduleData { get set }
}
