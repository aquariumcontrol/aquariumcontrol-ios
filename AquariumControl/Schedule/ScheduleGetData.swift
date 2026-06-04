//
//  ScheduleGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import Foundation
import SharedAquariumControl
import Observation
import Combine

/// A class that provides and manages schedule data, fetching it from a repository.
@Observable
@MainActor
class ScheduleGetData: ScheduleDataProvider {
    /// The schedule data for all actuators.
    var scheduleData: [ScheduleUiData] = []
    
    /// The schedule data for Balling mineral dosing.
    var scheduleBalling = ScheduleUiData.unknown()
    
    /// The schedule data for refill control.
    var scheduleRefill = ScheduleUiData.unknown()
    
    /// The schedule data for ventilation control.
    var scheduleVentilation = ScheduleUiData.unknown()
    
    /// The schedule data for heating control.
    var scheduleHeating = ScheduleUiData.unknown()
    
    /// A Boolean value that indicates whether the data is currently being loaded.
    var isLoading = false
    
    /// An optional error message if data loading fails.
    var errorMessage: String?
    
    /// The repository used to fetch and update schedule data (from KMP shared module).
    private let repository: ScheduleRepository
    
    /// Initializes a new schedule data provider with the specified repository.
    ///
    /// - Parameter repository: The repository to use. If `nil`, the default repository from dependency injection is used.
    init(repository: ScheduleRepository? = nil) {
        print("ScheduleGetData: init")
        self.repository = repository ?? DependencyInjection.shared.scheduleRepository
        
        // Start observing the scheduleFlow using our FlowCollector helper
        Task {
            do {
                try await self.repository.scheduleFlow.collect(
                    collector: FlowCollector<DataFetchResult<ScheduleEntries>> { [weak self] result in
                        self?.handleResult(result)
                    },
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    /// Triggers a refresh of the schedule data from the repository.
    func loadData() async {
        print("ScheduleGetData: loadData")
        do {
            try await repository.triggerRefresh()
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
    
    /// Saves the current schedule data to the repository.
    ///
    /// - Throws: An error if the save operation fails.
    func save() async throws {
        let entries = ScheduleEntries(
            ballingStartTime: scheduleBalling.startTime.toHoursFloat(),
            ballingStopTime: scheduleBalling.stopTime.toHoursFloat(),
            ballingLimitationActive: scheduleBalling.isActive,
            ballingScheduleLoaded: true,
            refillStartTime: scheduleRefill.startTime.toHoursFloat(),
            refillStopTime: scheduleRefill.stopTime.toHoursFloat(),
            refillLimitationActive: scheduleRefill.isActive,
            refillScheduleLoaded: true,
            ventilationStartTime: scheduleVentilation.startTime.toHoursFloat(),
            ventilationStopTime: scheduleVentilation.stopTime.toHoursFloat(),
            ventilationLimitationActive: scheduleVentilation.isActive,
            ventilationScheduleLoaded: true,
            heatingStartTime: scheduleHeating.startTime.toHoursFloat(),
            heatingStopTime: scheduleHeating.stopTime.toHoursFloat(),
            heatingLimitationActive: scheduleHeating.isActive,
            heatingScheduleLoaded: true
        )
        
        repository.updateLocalSchedule(newScheduleEntries: entries)
        try await repository.updateSchedule()
    }
    
    /// Handles the result of a data fetch from the repository.
    ///
    /// - Parameter result: The result of the data fetch.
    private func handleResult(_ result: DataFetchResult<ScheduleEntries>) {
        if (result as AnyObject) is DataFetchResultLoading {
            // print("ScheduleGetData: State is LOADING")
            self.isLoading = true
        } else if let success = result as? DataFetchResultSuccess<ScheduleEntries> {
            // print("ScheduleGetData: State is SUCCESS")
            self.isLoading = false
            if let entries = success.data {
                self.mapEntries(entries)
            }
        } else if let error = (result as AnyObject) as? DataFetchResultError {
            // print("ScheduleGetData: State is ERROR: \(error.errorMessage)")
            self.isLoading = false
            self.errorMessage = error.errorMessage
        }
    }
    
    /// Maps the schedule entries from the repository to the UI data model.
    ///
    /// - Parameter entries: The schedule entries to map.
    private func mapEntries(_ entries: ScheduleEntries) {
        self.scheduleBalling = ScheduleUiData(
            scheduleType: .balling,
            startTime: entries.ballingStartTime.toDate(),
            stopTime: entries.ballingStopTime.toDate(),
            isActive: entries.ballingLimitationActive
        )
        self.scheduleRefill = ScheduleUiData(
            scheduleType: .refill,
            startTime: entries.refillStartTime.toDate(),
            stopTime: entries.refillStopTime.toDate(),
            isActive: entries.refillLimitationActive
        )
        self.scheduleVentilation = ScheduleUiData(
            scheduleType: .ventilation,
            startTime: entries.ventilationStartTime.toDate(),
            stopTime: entries.ventilationStopTime.toDate(),
            isActive: entries.ventilationLimitationActive
        )
        self.scheduleHeating = ScheduleUiData(
            scheduleType: .heating,
            startTime: entries.heatingStartTime.toDate(),
            stopTime: entries.heatingStopTime.toDate(),
            isActive: entries.heatingLimitationActive
        )
        self.scheduleData = [scheduleBalling, scheduleRefill, scheduleVentilation, scheduleHeating]
    }
}

/// A private extension of `Float` to provide date conversion.
private extension Float {
    /// Converts the float value (representing hours) to a `Date`.
    ///
    /// - Returns: A `Date` object representing the hours.
    func toDate() -> Date {
        let hours = Int(self)
        let minutes = Int((self - Float(hours)) * 60)
        var components = DateComponents()
        components.hour = hours
        components.minute = minutes
        components.second = 0
        components.timeZone = TimeZone(abbreviation: "UTC")
        return Calendar.current.date(from: components) ?? Date()
    }
}

/// A private extension of `Date` to provide hour float conversion.
private extension Date {
    /// Converts the date to a float value representing hours in UTC.
    ///
    /// - Returns: A float value representing the hours and minutes.
    func toHoursFloat() -> Float {
        let calendar = Calendar.current
        let components = calendar.dateComponents(in: TimeZone(abbreviation: "UTC")!, from: self)
        let hours = Float(components.hour ?? 0)
        let minutes = Float(components.minute ?? 0)
        return hours + (minutes / 60.0)
    }
}

#if DEBUG
/// A mock data provider for schedule data used in previews and tests.
@MainActor
@Observable
class ScheduleMockData: ScheduleDataProvider {
    /// The schedule data for all actuators.
    var scheduleData: [ScheduleUiData] = []
    
    /// The schedule data for Balling mineral dosing.
    var scheduleBalling: ScheduleUiData
    
    /// The schedule data for refill control.
    var scheduleRefill: ScheduleUiData
    
    /// The schedule data for ventilation control.
    var scheduleVentilation: ScheduleUiData
    
    /// The schedule data for heating control.
    var scheduleHeating: ScheduleUiData
    
    /// Initializes a new mock schedule data provider with sample data.
    init() {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(abbreviation: "UTC")!
        let baseDate = calendar.date(from: DateComponents(year: 2024, month: 1, day: 1))!
        
        let t8 = calendar.date(bySettingHour: 8, minute: 0, second: 0, of: baseDate)!
        let t9 = calendar.date(bySettingHour: 9, minute: 0, second: 0, of: baseDate)!
        let t10 = calendar.date(bySettingHour: 10, minute: 0, second: 0, of: baseDate)!
        let t11 = calendar.date(bySettingHour: 11, minute: 0, second: 0, of: baseDate)!
        let t20 = calendar.date(bySettingHour: 20, minute: 0, second: 0, of: baseDate)!
        let t21 = calendar.date(bySettingHour: 21, minute: 0, second: 0, of: baseDate)!
        let t22 = calendar.date(bySettingHour: 22, minute: 0, second: 0, of: baseDate)!
        let t23 = calendar.date(bySettingHour: 23, minute: 0, second: 0, of: baseDate)!

        self.scheduleBalling = ScheduleUiData(scheduleType: .balling, startTime: t8, stopTime: t20, isActive: true)
        self.scheduleRefill = ScheduleUiData(scheduleType: .refill, startTime: t9, stopTime: t21, isActive: false)
        self.scheduleVentilation = ScheduleUiData(scheduleType: .ventilation, startTime: t10, stopTime: t22, isActive: true)
        self.scheduleHeating = ScheduleUiData(scheduleType: .heating, startTime: t11, stopTime: t23, isActive: true)
        self.scheduleData = [scheduleBalling, scheduleRefill, scheduleVentilation, scheduleHeating]
    }
    
    /// A mock implementation of `loadData`.
    func loadData() async {
        // print("ScheduleGetData: loadData")
        // No-op for mock
    }
}
#endif
