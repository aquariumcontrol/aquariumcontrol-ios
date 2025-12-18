//
//  ScheduleDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import Foundation

@MainActor
protocol ScheduleDataProvider: ObservableObject {
    var scheduleData: [ScheduleData] { get }
    var scheduleBalling: ScheduleData { get set }
    var scheduleRefill: ScheduleData { get set }
    var scheduleVentilation: ScheduleData { get set }
    var scheduleHeating: ScheduleData { get set }
    
    func loadData() async
}
