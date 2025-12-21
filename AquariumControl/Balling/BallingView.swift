//
//  BallingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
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

struct BallingView<ViewModelDosingData, ViewModelServerProfileData>: View where ViewModelDosingData: BallingDosingDataProvider, ViewModelServerProfileData: ServerProfileDataProvider {
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @ObservedObject var ballingDosingSetVals: ViewModelDosingData

    var body: some View {
        NavigationView {
            VStack {
                NavigationStack() {
                    List() {
                        Section("Dosing configuration") {
                            ForEach(ballingDosingSetVals.ballingDosingData.indices, id:\.self) { setValIdx in
                                NavigationLink(destination: BallingAdjustDosingView<ViewModelServerProfileData>(ballingSetVal: $ballingDosingSetVals.ballingDosingData[setValIdx])) {
                                    Button("\(ballingDosingSetVals.ballingDosingData[setValIdx].label)") {
                                        print ("BallingControl: set value for \(ballingDosingSetVals.ballingDosingData[setValIdx].label) selected")
                                    }
                                }
                            }
                        }
                        Section("History") {
                            NavigationLink(destination: BallingHistoryView(
                                ballingHistoryGetData: BallingGetEventData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Day),
                                scope: HistoryScope.Day)) {
                                    Button("View Balling events of last 24h") {}
                                }
                            NavigationLink(destination: BallingHistoryView(
                                ballingHistoryGetData: BallingGetEventData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Week),
                                scope: HistoryScope.Week)) {
                                    Button("View Balling events of last 7 days") {}
                                }
                        }
                    }
                }
            }
            .navigationTitle("Balling Mineral Dosing")
            .onAppear {
                Task {
                    await ballingDosingSetVals.loadData()
                }
            }
            .refreshable {
                await ballingDosingSetVals.loadData()
            }
        }
    }
    
    init(ballingDosingSetVals: ViewModelDosingData) {
        self.ballingDosingSetVals = ballingDosingSetVals
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct Balling_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<BallingDosingMockData> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Balling - standard",
                    state: BallingDosingMockData()
                )
            ],
            configure: { state in
                BallingView<BallingDosingMockData, ServerProfileMockData>(
                    ballingDosingSetVals: state
                ).environmentObject(ServerProfileMockData())
            }
        )
    }
}
#endif
