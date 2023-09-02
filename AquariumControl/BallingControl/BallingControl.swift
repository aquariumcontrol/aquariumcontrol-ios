//
//  BallingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import SwiftUI

struct BallingControl: View {
    @ObservedObject var serverProfileData: ServerProfileData
    @ObservedObject var ballingDosingSetVals: BallingGetDosingData

    var body: some View {
        VStack {
            NavigationStack() {
                List() {
                    Section("Dosing configuration") {
                        ForEach(ballingDosingSetVals.ballingDosingData.indices, id:\.self) { setValIdx in
                            NavigationLink(destination: BallingAdjustDosing(ballingSetVal: $ballingDosingSetVals.ballingDosingData[setValIdx], serverProfile:serverProfileData.serverProfileSelection)) {
                                Button("\(ballingDosingSetVals.ballingDosingData[setValIdx].label)") {
                                    print ("BallingControl: set value for \(ballingDosingSetVals.ballingDosingData[setValIdx].label) selected")
                                    //topicNavigationModel.selectedTopic = topic
                                }
                            }
                        }
                    }
                    Section("History") {
                        NavigationLink(destination: BallingHistory(ballingHistoryGetData: BallingGetEventData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Day), scope: HistoryScope.Day)) {
                            Button("View Balling events of last 24h") {}
                        }
                        NavigationLink(destination: BallingHistory(ballingHistoryGetData: BallingGetEventData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Week), scope: HistoryScope.Week)) {
                            Button("View Balling events of last 7 days") {}
                        }
                    }
                }
            }
            .navigationTitle("Balling Control")
        }
    }
    
    init(serverProfileData: ServerProfileData, ballingDosingSetVals: BallingGetDosingData) {
        self.serverProfileData = serverProfileData
        self.ballingDosingSetVals = ballingDosingSetVals
    }
}

struct BallingControl_Previews: PreviewProvider {
    static var previews: some View {
        BallingControl(serverProfileData: ServerProfileData(), ballingDosingSetVals: BallingGetDosingData(serverProfile: ServerProfileData().serverProfileSelection))
    }
}
