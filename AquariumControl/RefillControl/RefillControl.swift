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
                    NavigationLink(destination: RefillHistory(refillHistoryGetData: RefillGetData(serverProfile: serverProfileData.serverProfileSelection!, scope: RefillHistoryScope.Day), scope: RefillHistoryScope.Day)) {
                        Button("View refill events of last 24h") {
                            print("Refill events 24h")
                        }
                    }
                    NavigationLink(destination: RefillHistory(refillHistoryGetData: RefillGetData(serverProfile: serverProfileData.serverProfileSelection!, scope: RefillHistoryScope.Week), scope: RefillHistoryScope.Week)) {
                        Button("View refill events of last 7 days") {
                            print("Refill events 7 days")
                        }
                    }
                    Button("Start refill control") {
                        print("Start refill control")
                    }
                    Button("Stop refill control") {
                        print("Stop refill control")
                    }
                    Button("Reset errors") {
                        print("Reset errors")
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
