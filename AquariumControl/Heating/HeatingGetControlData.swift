//
//  HeatingGetControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.2023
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

/// A class that provides heating control data by interacting with a repository.
@Observable
@MainActor
class HeatingGetControlData: HeatingControlDataProvider {
    // MARK: - Protocol Conformance
    /// The temperature at which the heating should switch on.
    var heatingSwitchOnTemperature: Double = 23.5 {
        didSet { 
            if oldValue != heatingSwitchOnTemperature {
                debounceSync() 
            }
        }
    }
    /// The temperature at which the heating should switch off.
    var heatingSwitchOffTemperature: Double = 27.5 {
        didSet { 
            if oldValue != heatingSwitchOffTemperature {
                debounceSync() 
            }
        }
    }
    
    /// The list of heating control data entries.
    var heatingControlData: [HeatingControlData] = []
    
    /// The repository used for fetching and updating heating values.
    private let repository: HeatingSetValsRepository
    /// A flag indicating if an update is currently being processed from a flow.
    private var isUpdatingFromFlow = false
    
    /// A private class to manage asynchronous tasks.
    private class TaskManager {
        /// The task for collecting data from the repository flow.
        var collection: Task<Void, Never>?
        /// The task for synchronizing data updates.
        var sync: Task<Void, Never>?
        /// Cancels tasks upon deinitialization.
        deinit {
            collection?.cancel()
            sync?.cancel()
        }
    }
    /// The task manager instance.
    private let taskManager = TaskManager()

    /// Initializes the data provider with an optional repository.
    /// - Parameter repository: The repository to use. If nil, the default instance is used.
    init(repository: HeatingSetValsRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.heatingSetValsRepository
        
        taskManager.collection = Task { [weak self] in
            guard let repository = self?.repository else { return }
            do {
                try await repository.heatingSetValsFlow.collect(
                    collector: FlowCollector<DataFetchResult<HeatingSetVals>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    /// Loads the heating control data from the repository.
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("HeatingGetControlData: Error: \(error)")
        }
    }
    
    /// Saves the current heating control values to the repository.
    /// - Throws: An error if the save operation fails.
    func save() async throws {
        taskManager.sync?.cancel()
        try await repository.updateValues()
    }
    
    /// Handles the result of a data fetch from the repository.
    /// - Parameter result: The result of the data fetch.
    private func handleResult(_ result: DataFetchResult<HeatingSetVals>) {
        if let success = result as? DataFetchResultSuccess<HeatingSetVals> {
            if let data = success.data {
                // Only update if values actually changed to avoid triggering unnecessary re-renders
                if data.heatingSwitchOnTemp != self.heatingSwitchOnTemperature || 
                   data.heatingSwitchOffTemp != self.heatingSwitchOffTemperature ||
                   self.heatingControlData.isEmpty {
                    
                    self.isUpdatingFromFlow = true
                    self.heatingSwitchOnTemperature = data.heatingSwitchOnTemp
                    self.heatingSwitchOffTemperature = data.heatingSwitchOffTemp
                    self.heatingControlData = [HeatingControlData(
                        heatingSwitchOnTemperature: data.heatingSwitchOnTemp,
                        heatingSwitchOffTemperature: data.heatingSwitchOffTemp
                    )]
                    self.isUpdatingFromFlow = false
                }
            }
        }
    }
    
    /// Debounces the synchronization of local values to the repository.
    private func debounceSync() {
        guard !isUpdatingFromFlow else { return }
        
        taskManager.sync?.cancel()
        taskManager.sync = Task {
            try? await Task.sleep(nanoseconds: 250_000_000) // Increased to 250ms
            guard !Task.isCancelled else { return }
            
            let newSetVals = HeatingSetVals(
                heatingSwitchOnTemp: heatingSwitchOnTemperature,
                heatingSwitchOffTemp: heatingSwitchOffTemperature
            )
            repository.updateLocalValues(heatingSetVals: newSetVals)
        }
    }
}

#if DEBUG
/// A mock class for providing heating control data during development and testing.
@MainActor
@Observable
class HeatingControlMockData: HeatingControlDataProvider {
    /// The mock temperature at which the heating should switch on.
    var heatingSwitchOnTemperature: Double = 24.0
    /// The mock temperature at which the heating should switch off.
    var heatingSwitchOffTemperature: Double = 25.5
    /// The list of mock heating control data entries.
    var heatingControlData: [HeatingControlData] = []
    
    /// Initializes the mock provider with initial data.
    init() {
        let initialData = HeatingControlData(
            heatingSwitchOnTemperature: heatingSwitchOnTemperature,
            heatingSwitchOffTemperature: heatingSwitchOffTemperature
        )
        self.heatingControlData = [initialData]
    }
    
    /// Simulates loading heating control data.
    func loadData() async {
        try? await Task.sleep(nanoseconds: 500_000_000)
        if heatingControlData.isEmpty {
            let mockEntry = HeatingControlData(
                heatingSwitchOnTemperature: heatingSwitchOnTemperature,
                heatingSwitchOffTemperature: heatingSwitchOffTemperature
            )
            self.heatingControlData = [mockEntry]
        }
    }

    /// Simulates saving heating control data.
    func save() async throws { 
        try? await Task.sleep(nanoseconds: 100_000_000) 
    }
}
#endif
