//
//  ScheduleDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import Foundation

protocol ScheduleDataProvider: ObservableObject {
    @MainActor var scheduleData: [ScheduleData] { get }
    @MainActor var scheduleBalling: ScheduleData { get set }
    @MainActor var scheduleRefill: ScheduleData { get set }
    @MainActor var scheduleVentilation: ScheduleData { get set }
    @MainActor var scheduleHeating: ScheduleData { get set }
}
