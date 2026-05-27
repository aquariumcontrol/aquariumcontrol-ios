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
class VentilationGetControlData: VentilationControlDataProvider {
    var ventilationSwitchOnTemp: Double = 27.0 {
        didSet { syncToRepository() }
    }
    var ventilationSwitchOffTemp: Double = 25.0 {
        didSet { syncToRepository() }
    }
    
    var ventilationSetVals: SharedAquariumControl.VentilationSetVals?

    private var isUpdatingFromFlow = false
    private let serverProfile: SharedAquariumControl.ControllerProfile?
    private let repository: VentilationSetValsRepository
    
    init(serverProfile: SharedAquariumControl.ControllerProfile?, repository: VentilationSetValsRepository? = nil) {
        self.serverProfile = serverProfile
        self.repository = repository ?? DependencyInjection.shared.ventilationSetValsRepository
        
        Task {
            self.repository.ventilationSetValsFlow.collect(
                collector: FlowCollector<DataFetchResult<SharedAquariumControl.VentilationSetVals>> { [weak self] result in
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
            print("VentilationGetControlData: Error loading data: \(error)")
        }
    }
    
    func saveSetVals() async throws {
        try await repository.updateValues()
    }
    
    func resetSetVals() {
        repository.reset()
    }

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
@MainActor
@Observable
class VentilationControlMockData: VentilationControlDataProvider {
    var ventilationSwitchOnTemp: Double = 27.0
    var ventilationSwitchOffTemp: Double = 25.0
    var ventilationSetVals: SharedAquariumControl.VentilationSetVals?

    init() {
        self.ventilationSetVals = SharedAquariumControl.VentilationSetVals(
            ventilationSwitchOffTemp: 25.0,
            ventilationSwitchOnTemp: 27.0
        )
    }

    func loadData() async {}
    func saveSetVals() async throws {}
    func resetSetVals() {}
}
#endif
