//
//  HeatingGetControlData.swift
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

@Observable
@MainActor
class HeatingGetControlData: HeatingControlDataProvider {
    // MARK: - Protocol Conformance
    var heatingSwitchOnTemperature: Double = 23.5 {
        didSet { syncToRepository() }
    }
    var heatingSwitchOffTemperature: Double = 27.5 {
        didSet { syncToRepository() }
    }
    
    var heatingControlData: [HeatingControlData] = []
    
    private let repository: HeatingSetValsRepository
    private var isUpdatingFromFlow = false

    init(repository: HeatingSetValsRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.heatingSetValsRepository
        
        Task {
            self.repository.heatingSetValsFlow.collect(
                collector: FlowCollector<DataFetchResult<HeatingSetVals>> { [weak self] result in
                    self?.handleResult(result)
                },
                completionHandler: { _ in }
            )
        }
    }
    
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("HeatingGetControlData: Error: \(error)")
        }
    }
    
    func save() async throws {
        // Current values are already synced to repository's local state via syncToRepository()
        try await repository.updateValues()
    }
    
    private func handleResult(_ result: DataFetchResult<HeatingSetVals>) {
        if let success = result as? DataFetchResultSuccess<HeatingSetVals> {
            if let data = success.data {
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
    
    private func syncToRepository() {
        guard !isUpdatingFromFlow else { return }
        
        let newSetVals = HeatingSetVals(
            heatingSwitchOnTemp: heatingSwitchOnTemperature,
            heatingSwitchOffTemp: heatingSwitchOffTemperature
        )
        repository.updateLocalValues(heatingSetVals: newSetVals)
    }
}

#if DEBUG
@MainActor
@Observable
class HeatingControlMockData: HeatingControlDataProvider {
    var heatingSwitchOnTemperature: Double = 24.0
    var heatingSwitchOffTemperature: Double = 25.5
    var heatingControlData: [HeatingControlData] = []
    
    init() {
        let initialData = HeatingControlData(
            heatingSwitchOnTemperature: heatingSwitchOnTemperature,
            heatingSwitchOffTemperature: heatingSwitchOffTemperature
        )
        self.heatingControlData = [initialData]
    }
    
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

    func save() async throws { 
        try? await Task.sleep(nanoseconds: 100_000_000) 
    }
}
#endif
