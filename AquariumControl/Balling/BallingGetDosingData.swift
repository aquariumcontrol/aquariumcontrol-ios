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
class BallingGetDosingData: BallingDosingDataProvider {
    var ballingDosingData: [BallingSetVal] = []
    
    private let repository: BallingProfilesRepository
    
    init(repository: BallingProfilesRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.ballingProfilesRepository
        
        Task {
            self.repository.ballingProfiles.collect(
                collector: FlowCollector<DataFetchResult<NSArray>> { [weak self] result in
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
            print("BallingGetDosingData: Error: \(error)")
        }
    }
    
    func updateProfile(ballingSetVal: BallingSetVal) async throws {
        try await repository.updateBallingProfile(ballingProfile: ballingSetVal.profile)
    }

    private func handleResult(_ result: DataFetchResult<NSArray>) {
        if let success = result as? DataFetchResultSuccess<NSArray> {
            if let items = success.data as? [BallingProfile] {
                self.ballingDosingData = items.map { profile in
                    BallingSetVal(pumpId: Int(profile.pumpId), volume: profile.volume, label: profile.label)
                }
            }
        }
    }
}

#if DEBUG
@MainActor
@Observable
class BallingDosingMockData: BallingDosingDataProvider {
    var ballingDosingData: [BallingSetVal] = []
    
    init() {
        self.ballingDosingData = [
            BallingSetVal(pumpId: 1, volume: 10.5, label: "KH"),
            BallingSetVal(pumpId: 2, volume: 5.0, label: "Ca"),
            BallingSetVal(pumpId: 3, volume: 2.0, label: "Mg")
        ]
    }
    
    func loadData() async {}
    func updateProfile(ballingSetVal: BallingSetVal) async throws {}
}
#endif
