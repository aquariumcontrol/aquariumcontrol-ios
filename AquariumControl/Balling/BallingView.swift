//
//  BallingView.swift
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

import SwiftUI
import SharedAquariumControl

/// A view for managing Balling mineral dosing.
// [impl->SW_REQ__ios__ui_balling_manager]
struct BallingView<ViewModelDosingData, ViewModelServerProfileData>: View where
    ViewModelDosingData: BallingDosingDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    /// The server profile data provider.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    /// The data provider for Balling dosing set values.
    var ballingDosingSetVals: ViewModelDosingData
    /// The initial date for history display.
    var initialDate: Date

    /// The content and behavior of the view.
    var body: some View {
        @Bindable var provider = ballingDosingSetVals
        NavigationStack() {
            List() {
                Section("Dosing configuration") {
                    ForEach(provider.ballingDosingData.indices, id:\.self) { setValIdx in
                        NavigationLink(destination: BallingAdjustDosingView<ViewModelDosingData, ViewModelServerProfileData>(
                            ballingSetVal: $provider.ballingDosingData[setValIdx],
                            ballingDosingDataProvider: provider
                        )) {
                            Button("\(provider.ballingDosingData[setValIdx].profile.label)") {
                                print ("BallingControl: set value for \(provider.ballingDosingData[setValIdx].profile.label) selected")
                            }
                        }
                    }
                }
                Section("History") {
                    NavigationLink(destination: BallingHistoryView<PagedHistoryGetData<BallingEvent>, ViewModelServerProfileData>(
                        ballingHistoryGetData: PagedHistoryGetData<BallingEvent>(
                            initialDate: initialDate,
                            fetchStartDate: {
                                let repo = DependencyInjection.shared.ballingHistoryRepository
                                guard let startMs = try await repo.getHistoryStart() else { return nil }
                                return Date(timeIntervalSince1970: Double(startMs.int64Value) / 1000.0)
                            },
                            fetchEventsForDate: { dateMs in
                                let repo = DependencyInjection.shared.ballingHistoryRepository
                                let items = try await repo.getHistory(date: dateMs)
                                return items.compactMap { $0 as? BallingHistoryLogEntry }.map(BallingEvent.init(event:))
                            }
                        ))) {
                            Button("View Balling events history") {}
                        }
                }
            }
            .navigationTitle("Balling Mineral Dosing")
            .onAppear {
                Task {
                    await provider.loadData()
                }
            }
            .refreshable {
                await provider.loadData()
            }
        }
    }
    
    /// Initializes a new instance of `BallingView`.
    /// - Parameters:
    ///   - ballingDosingSetVals: The data provider for Balling dosing set values.
    ///   - initialDate: The initial date for history display.
    init(ballingDosingSetVals: ViewModelDosingData, initialDate: Date) {
        self.ballingDosingSetVals = ballingDosingSetVals
        self.initialDate = initialDate
    }
}

#if DEBUG
import PreviewSnapshots

/// Previews for the `BallingView`.
@MainActor
struct Balling_Previews: PreviewProvider {
    /// The previews to display.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for previewing the view.
    @MainActor
    static var snapshots: PreviewSnapshots<PreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Balling - standard",
                    state: PreviewState()
                )
            ],
            configure: { state in
                BallingView<BallingDosingMockData, ServerProfileMockData>(
                    ballingDosingSetVals: state.dosingMockData,
                    initialDate: Date()
                ).environment(ServerProfileMockData())
            }
        )
    }
    
    /// The state used for previews.
    @MainActor
    struct PreviewState {
        /// Mock dosing data for previews.
        let dosingMockData = BallingDosingMockData()
    }
}
#endif
