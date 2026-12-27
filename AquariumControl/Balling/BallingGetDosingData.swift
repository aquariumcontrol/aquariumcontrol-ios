//
//  BallingGetDosingData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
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

/// A data provider that fetches and manages Balling dosing data from a repository.
@Observable
@MainActor
class BallingGetDosingData: BallingDosingDataProvider {
    /// The list of Balling dosing set values.
    var ballingDosingData: [BallingSetVal] = []
    
    /// The repository used for fetching Balling profiles.
    private let repository: BallingProfilesRepository
    
    /// Initializes a new instance of `BallingGetDosingData`.
    /// - Parameter repository: The repository to use. If nil, the shared instance is used.
    init(repository: BallingProfilesRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.ballingProfilesRepository
        
        Task {
            do {
                try await self.repository.ballingProfiles.collect(
                    collector: FlowCollector<DataFetchResult<NSArray>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    /// Loads the Balling dosing data by triggering a refresh in the repository.
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("BallingGetDosingData: Error: \(error)")
        }
    }
    
    /// Updates a specific Balling profile in the repository.
    /// - Parameter ballingSetVal: The set value containing the profile to update.
    func updateProfile(ballingSetVal: BallingSetVal) async throws {
        try await repository.updateBallingProfile(ballingProfile: ballingSetVal.profile)
    }

    /// Executes a specific Balling dosing profile immediately via the repository.
    /// - Parameter pumpId: The pump ID of the Balling profile to execute.
    func executeProfile(pumpId: Int) async throws {
        try await repository.executeBallingProfile(pumpId: Int32(pumpId))
    }

    /// Handles the result of a data fetch from the repository.
    /// - Parameter result: The result of the data fetch.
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
/// A mock data provider for Balling dosing data used during development and testing.
@MainActor
@Observable
class BallingDosingMockData: BallingDosingDataProvider {
    /// The list of mock Balling dosing set values.
    var ballingDosingData: [BallingSetVal] = []
    
    /// Initializes a new instance of `BallingDosingMockData` with default mock values.
    init() {
        self.ballingDosingData = [
            BallingSetVal(pumpId: 1, volume: 10.5, label: "KH"),
            BallingSetVal(pumpId: 2, volume: 5.0, label: "Ca"),
            BallingSetVal(pumpId: 3, volume: 2.0, label: "Mg")
        ]
    }
    
    /// A mock implementation of `loadData`.
    func loadData() async {}
    /// A mock implementation of `updateProfile`.
    func updateProfile(ballingSetVal: BallingSetVal) async throws {}
    /// A mock implementation of `executeProfile`.
    func executeProfile(pumpId: Int) async throws {}
}
#endif
