//
//  RefillControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.08.23.
//

import SwiftUI

struct RefillControl: View {
    @ObservedObject var serverProfileData: ServerProfileData

    var body: some View {
        VStack {
            NavigationStack() {
                List() {
                    NavigationLink(destination: RefillHistory(refillHistoryGetData: RefillGetData(serverProfile: serverProfileData.serverProfileSelection, scope: RefillHistoryScope.Day), scope: RefillHistoryScope.Day)) {
                        Button("View refill events of last 24h") {}
                    }
                    NavigationLink(destination: RefillHistory(refillHistoryGetData: RefillGetData(serverProfile: serverProfileData.serverProfileSelection, scope: RefillHistoryScope.Week), scope: RefillHistoryScope.Week)) {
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

struct RefillControl_Previews: PreviewProvider {
    static var previews: some View {
        RefillControl(serverProfileData: ServerProfileData())
    }
}
