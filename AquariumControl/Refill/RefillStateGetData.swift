//
//  RefillStateGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.05.26.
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
class RefillStateGetData: RefillStateDataProvider {
    var refillState: SharedAquariumControl.RefillState = .unknown
    
    private let repository: RefillRepository
    
    init(repository: RefillRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.refillRepository
        
        Task {
            do {
                try await self.repository.refillStateFlow.collect(
                    collector: FlowCollector<DataFetchResult<SharedAquariumControl.RefillState>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("RefillStateGetData: Error: \(error)")
        }
    }
    
    func sendStartRequest() async throws {
        try await repository.sendStartRequest()
    }
    
    func sendStopRequest() async throws {
        try await repository.sendStopRequest()
    }
    
    func sendResetRequest() async throws {
        try await repository.sendResetRequest()
    }

    private func handleResult(_ result: DataFetchResult<SharedAquariumControl.RefillState>) {
        if let success = result as? DataFetchResultSuccess<SharedAquariumControl.RefillState> {
            if let state = success.data {
                self.refillState = state
            }
        }
    }
}

#if DEBUG
@MainActor
@Observable
class RefillStateMockData: RefillStateDataProvider {
    var refillState: SharedAquariumControl.RefillState = .unknown
    
    init(mockRefillState: SharedAquariumControl.RefillState) {
        refillState = mockRefillState
    }
    
    func loadData() async {}
    func sendStartRequest() async throws {}
    func sendStopRequest() async throws {}
    func sendResetRequest() async throws {}
}
#endif
