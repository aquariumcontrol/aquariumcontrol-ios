//
//  FeedControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import SwiftUI

struct FeedControl: View {
    @EnvironmentObject var serverProfileData: ServerProfileData

    var body: some View {
        VStack {
            NavigationStack() {
                List() {
                    NavigationLink(destination: FeedHistory(feedHistoryGetData: FeedHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Day), scope: HistoryScope.Day)) {
                        Button("View feed events of last 24h") {}
                    }
                    NavigationLink(destination: FeedHistory(feedHistoryGetData: FeedHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Week), scope: HistoryScope.Week)) {
                        Button("View feed events of last 7 days") {}
                    }
                }
            }
            .navigationTitle("Feed Control")
        }
    }
}

struct FeedControl_Previews: PreviewProvider {
    static var previews: some View {
        FeedControl()
    }
}
