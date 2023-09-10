//
//  FeedControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import SwiftUI

struct FeedControl: View {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var feedProfileGetData: FeedProfileGetData
    
    var body: some View {
        VStack {
            NavigationStack() {
                List() {
                    Section("Feed profiles") {
                        ForEach(feedProfileGetData.feedProfileData.indices, id:\.self) { profileIdx in
                            NavigationLink(destination: FeedProfileDisplay(feedProfile: feedProfileGetData.feedProfileData[profileIdx])) {
                            Button("\(feedProfileGetData.feedProfileData[profileIdx].profileName)") {
                                    print ("FeedControl: profile idx value for \(feedProfileGetData.feedProfileData[profileIdx].profileName) selected")
                                }
                            }
                        }
                    }
                    Section("Feed history") {
                        NavigationLink(destination: FeedHistory(feedHistoryGetData: FeedHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Day), scope: HistoryScope.Day)) {
                            Button("View feed events of last 24h") {}
                        }
                        NavigationLink(destination: FeedHistory(feedHistoryGetData: FeedHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Week), scope: HistoryScope.Week)) {
                            Button("View feed events of last 7 days") {}
                        }
                    }
                }
            }
            .navigationTitle("Feed Control")
        }
    }
}

struct FeedControl_Previews: PreviewProvider {
    static var previews: some View {
        FeedControl(feedProfileGetData: FeedProfileGetData(serverProfile: ServerProfileData().serverProfileSelection)).environmentObject(ServerProfileData())
    }
}
