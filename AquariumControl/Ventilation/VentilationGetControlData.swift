//
//  VentilationGetControlData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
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

/// A class that manages fetching and providing ventilation control data.
@Observable
@MainActor
class VentilationGetControlData: VentilationControlDataProvider {
    /// The temperature at which ventilation should switch on.
    var ventilationSwitchOnTemp: Double = 27.0 {
        didSet { syncToRepository() }
    }
    
    /// The temperature at which ventilation should switch off.
    var ventilationSwitchOffTemp: Double = 25.0 {
        didSet { syncToRepository() }
    }
    
    /// The ventilation control settings.
    var ventilationSetVals: SharedAquariumControl.VentilationSetVals?

    /// Indicates whether the data is currently being updated from the repository flow.
    private var isUpdatingFromFlow = false
    
    /// The server profile associated with this ventilation control.
    private let serverProfile: SharedAquariumControl.ControllerProfile?
    
    /// The repository used to fetch and update ventilation control data.
    private let repository: VentilationSetValsRepository
    
    /// Initializes a new instance of `VentilationGetControlData`.
    /// - Parameters:
    ///   - serverProfile: The server profile.
    ///   - repository: An optional `VentilationSetValsRepository` instance. If nil, the default instance from `DependencyInjection` is used.
    init(serverProfile: SharedAquariumControl.ControllerProfile?, repository: VentilationSetValsRepository? = nil) {
        self.serverProfile = serverProfile
        self.repository = repository ?? DependencyInjection.shared.ventilationSetValsRepository
        
        Task {
            do {
                try await self.repository.ventilationSetValsFlow.collect(
                    collector: FlowCollector<DataFetchResult<SharedAquariumControl.VentilationSetVals>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    /// Triggers a refresh of the ventilation control data from the repository.
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("VentilationGetControlData: Error loading data: \(error)")
        }
    }
    
    /// Saves the current ventilation control settings to the repository.
    /// - Throws: An error if the save operation fails.
    func saveSetVals() async throws {
        try await repository.updateValues()
    }
    
    /// Resets the ventilation control settings in the repository.
    func resetSetVals() {
        repository.reset()
    }

    /// Handles the result of a ventilation control data fetch.
    /// - Parameter result: The result of the data fetch.
    private func handleResult(_ result: DataFetchResult<SharedAquariumControl.VentilationSetVals>) {
        if let success = result as? DataFetchResultSuccess<SharedAquariumControl.VentilationSetVals> {
            if let data = success.data {
                self.isUpdatingFromFlow = true
                self.ventilationSwitchOnTemp = data.ventilationSwitchOnTemp
                self.ventilationSwitchOffTemp = data.ventilationSwitchOffTemp
                self.ventilationSetVals = data
                self.isUpdatingFromFlow = false
            }
        }
    }
    
    /// Synchronizes the local values to the repository.
    private func syncToRepository() {
        guard !isUpdatingFromFlow else { return }
        
        let newSetVals = SharedAquariumControl.VentilationSetVals(
            ventilationSwitchOffTemp: ventilationSwitchOffTemp,
            ventilationSwitchOnTemp: ventilationSwitchOnTemp
        )
        repository.updateLocalValues(ventilationSetVals: newSetVals)
    }
}

#if DEBUG
/// A mock implementation of `VentilationControlDataProvider` for testing and previews.
@MainActor
@Observable
class VentilationControlMockData: VentilationControlDataProvider {
    /// The temperature at which ventilation should switch on.
    var ventilationSwitchOnTemp: Double = 27.0
    
    /// The temperature at which ventilation should switch off.
    var ventilationSwitchOffTemp: Double = 25.0
    
    /// The mock ventilation control settings.
    var ventilationSetVals: SharedAquariumControl.VentilationSetVals?

    /// Initializes a new instance of `VentilationControlMockData`.
    init() {
        self.ventilationSetVals = SharedAquariumControl.VentilationSetVals(
            ventilationSwitchOffTemp: 25.0,
            ventilationSwitchOnTemp: 27.0
        )
    }

    /// A mock implementation of `loadData` that does nothing.
    func loadData() async {}
    
    /// A mock implementation of `saveSetVals` that does nothing.
    func saveSetVals() async throws {}
    
    /// A mock implementation of `resetSetVals` that does nothing.
    func resetSetVals() {}
}
#endif
