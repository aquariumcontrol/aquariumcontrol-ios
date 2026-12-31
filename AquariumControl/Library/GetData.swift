//
//  GetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 21.08.23.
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

/// A class for managing dependency injection into the shared KMP framework.
// [impl->SW_REQ__ios__kmp_di_and_flow_bridge]
@MainActor
class DependencyInjection {
    /// The shared singleton instance.
    static let shared = DependencyInjection()
    
    /// The iOS component for shared logic.
    let iosComponent: IosComponent
    
    /// Initializes the dependency injection system.
    private init() {
        print("DependencyInjection: Creating IosComponent")
        self.iosComponent = IosComponentFactoryKt.createIosComponent()
        print("DependencyInjection: IosComponent created")
    }
    
    /// The session manager.
    var sessionManager: SessionManager { iosComponent.sessionManager }
    /// The server profile repository.
    var serverProfileRepository: ServerProfileRepository { iosComponent.serverProfileRepository }
    /// The time data series repository.
    var timeDataSeriesRepository: TimeDataRepository { iosComponent.timeDataRepository }
    /// The overview repository.
    var overviewRepository: OverviewRepository { iosComponent.overviewRepository }
    /// The refill repository.
    var refillRepository: RefillRepository { iosComponent.refillRepository }
    /// The refill history repository.
    var refillHistoryRepository: RefillHistoryRepository { iosComponent.refillHistoryRepository }
    /// The balling profiles repository.
    var ballingProfilesRepository: BallingProfilesRepository { iosComponent.ballingProfilesRepository }
    /// The balling history repository.
    var ballingHistoryRepository: BallingHistoryRepository { iosComponent.ballingHistoryRepository }
    /// The feed profiles repository.
    var feedProfilesRepository: FeedProfilesRepository { iosComponent.feedProfilesRepository }
    /// The feed schedule repository.
    var feedScheduleRepository: FeedScheduleRepository { iosComponent.feedScheduleRepository }
    /// The feed history repository.
    var feedHistoryRepository: FeedHistoryRepository { iosComponent.feedHistoryRepository }
    /// The heating set values repository.
    var heatingSetValsRepository: HeatingSetValsRepository { iosComponent.heatingSetValsRepository }
    /// The heating statistics repository.
    var heatingStatsRepository: HeatingStatsRepository { iosComponent.heatingStatsRepository }
    /// The schedule repository.
    var scheduleRepository: ScheduleRepository { iosComponent.scheduleRepository }
    /// The time data repository.
    var timeDataRepository: TimeDataRepository { iosComponent.timeDataRepository }
    /// The ventilation set values repository.
    var ventilationSetValsRepository: VentilationSetValsRepository { iosComponent.ventilationSetValsRepository }
}

/// A collector for Kotlin coroutine flows.
// [impl->SW_REQ__ios__kmp_di_and_flow_bridge]
@MainActor class FlowCollector<T>: Kotlinx_coroutines_coreFlowCollector {
    /// The callback to execute when a value is emitted.
    let callback: (T) -> Void
    /// Initializes a new flow collector.
    /// - Parameter callback: The callback to execute when a value is emitted.
    init(callback: @escaping (T) -> Void) { self.callback = callback }
    /// Emits a value to the collector.
    /// - Parameters:
    ///   - value: The value to emit.
    ///   - completionHandler: A completion handler to call when emission is complete.
    nonisolated func emit(value: Any?, completionHandler: @escaping (Error?) -> Void) {
        Task { @MainActor in
            self.emitIsolated(value: value)
        }
        completionHandler(nil)
    }

    /// Emits a value to the collector in an isolated context.
    /// - Parameter value: The value to emit.
    func emitIsolated(value: Any?) {
        if let v = value as? T {
            callback(v)
        }
        /* completionHandler(nil) moved out */
    }
}
