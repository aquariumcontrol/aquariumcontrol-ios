//
//  BallingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import SwiftUI

struct BallingView: View {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var ballingDosingSetVals: BallingGetDosingData

    var body: some View {
        VStack {
            NavigationStack() {
                List() {
                    Section("Dosing configuration") {
                        ForEach(ballingDosingSetVals.ballingDosingData.indices, id:\.self) { setValIdx in
                            NavigationLink(destination: BallingAdjustDosingView(ballingSetVal: $ballingDosingSetVals.ballingDosingData[setValIdx], serverProfile:serverProfileData.serverProfileSelection)) {
                                Button("\(ballingDosingSetVals.ballingDosingData[setValIdx].label)") {
                                    print ("BallingControl: set value for \(ballingDosingSetVals.ballingDosingData[setValIdx].label) selected")
                                }
                            }
                        }
                    }
                    Section("History") {
                        NavigationLink(destination: BallingHistoryView(ballingHistoryGetData: BallingGetEventData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Day), scope: HistoryScope.Day)) {
                            Button("View Balling events of last 24h") {}
                        }
                        NavigationLink(destination: BallingHistoryView(ballingHistoryGetData: BallingGetEventData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Week), scope: HistoryScope.Week)) {
                            Button("View Balling events of last 7 days") {}
                        }
                    }
                }
            }
            .navigationTitle("Balling Control")
        }
    }
    
    init(ballingDosingSetVals: BallingGetDosingData) {
        self.ballingDosingSetVals = ballingDosingSetVals
    }
}

struct BallingView_Previews: PreviewProvider {
    static var previews: some View {
        BallingView(ballingDosingSetVals: BallingGetDosingData(serverProfile: ServerProfileData().serverProfileSelection)).environmentObject(ServerProfileData())
    }
}
