//
//  BallingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import SwiftUI

struct BallingControl: View {
    @ObservedObject var serverProfileData: ServerProfileData

    var body: some View {
        VStack {
            NavigationStack() {
                List() {
                    Section("Dosing configuration") {
                        Button("KH Dosing") {}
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
}

struct BallingControl_Previews: PreviewProvider {
    static var previews: some View {
        BallingControl(serverProfileData: ServerProfileData())
    }
}
