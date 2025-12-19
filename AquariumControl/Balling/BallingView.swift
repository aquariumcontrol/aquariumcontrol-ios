//
//  BallingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import SwiftUI

struct BallingView<ViewModelDosingData, ViewModelServerProfileData>: View where ViewModelDosingData: BallingDosingDataProvider, ViewModelServerProfileData: ServerProfileDataProvider {
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @ObservedObject var ballingDosingSetVals: ViewModelDosingData

    var body: some View {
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
            .navigationTitle("Balling Control")
        }
        .onAppear {
            Task {
                await ballingDosingSetVals.loadData()
            }
        }
        .refreshable {
            await ballingDosingSetVals.loadData()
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
