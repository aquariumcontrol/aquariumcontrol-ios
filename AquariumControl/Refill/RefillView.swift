//
//  RefillControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.08.23.
//

import SwiftUI

struct RefillView: View {
    @EnvironmentObject var serverProfileData: ServerProfileData

    var body: some View {
        VStack {
            NavigationStack() {
                List() {
                    NavigationLink(destination: RefillHistoryView(refillHistoryGetData: RefillHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Day), scope: HistoryScope.Day)) {
                        Button("View refill events of last 24h") {}
                    }
                    NavigationLink(destination: RefillHistoryView(refillHistoryGetData: RefillHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Week), scope: HistoryScope.Week)) {
                        Button("View refill events of last 7 days") {}
                    }
                    Button("Start refill control") {
                        _ = RefillPostData(serverProfile: serverProfileData.serverProfileSelection, command: .Start)
                    }
                    Button("Stop refill control") {
                        _ = RefillPostData(serverProfile: serverProfileData.serverProfileSelection, command: .Stop)
                    }
                    Button("Reset errors") {
                        _ = RefillPostData(serverProfile: serverProfileData.serverProfileSelection, command: .ResetErrors)
                    }
                }
            }
            .navigationTitle("Refill Control")
        }
    }
}

struct RefillView_Previews: PreviewProvider {
    static var previews: some View {
        RefillView().environmentObject(ServerProfileData())
    }
}
