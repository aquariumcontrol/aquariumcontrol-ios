//
//  FeedControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import SwiftUI

struct FeedView: View {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var feedProfileGetData: FeedProfileGetData
    @ObservedObject var feedScheduleGetEntries: FeedScheduleGetEntries
    
    private let dateFormatter: DateFormatter

    init(feedProfileGetData: FeedProfileGetData, feedScheduleGetEntries: FeedScheduleGetEntries) {
        self.feedProfileGetData = feedProfileGetData
        self.feedScheduleGetEntries = feedScheduleGetEntries
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
    }
    
    var body: some View {
        VStack {
            NavigationStack() {
                List() {
                    Section("Feed profile modification") {
                        ForEach(feedProfileGetData.feedProfileData.indices, id:\.self) { profileIdx in
                            let feedProfile = feedProfileGetData.feedProfileData[profileIdx]
                            NavigationLink(destination: FeedProfileModificationView(feedProfile: feedProfile, serverProfile: serverProfileData.serverProfileSelection, feedProfileGetData: feedProfileGetData)) {
                                Button("\(feedProfile.profileName)") {}
                            }
                        }
                    }
                    NavigationLink(destination: FeedProfileCreateNewView(serverProfile: serverProfileData.serverProfileSelection, feedProfileGetData: feedProfileGetData)) {
                        Button("Create new feed profile") {}
                    }
                    Section("Feed profile scheduling") {
                        ForEach(feedProfileGetData.feedProfileData.indices, id:\.self) { profileIdx in
                            let feedProfile = feedProfileGetData.feedProfileData[profileIdx]
                            NavigationLink(destination: FeedScheduleCreateNewEntryView(serverProfile: serverProfileData.serverProfileSelection!, feedProfile: feedProfile)) {
                                Button("\(feedProfile.profileName)") {}
                            }
                        }
                    }
                    Section("Feed schedule entries") {
                        ForEach(feedScheduleGetEntries.feedScheduleEntries.indices, id:\.self) { profileIdx in
                            NavigationLink(destination: FeedScheduleRemoveEntryView(serverProfile: serverProfileData.serverProfileSelection!, feedScheduleEntry: $feedScheduleGetEntries.feedScheduleEntries[profileIdx], feedScheduleGetEntries: feedScheduleGetEntries)) {
                                Button(feedScheduleGetEntries.feedScheduleEntries[profileIdx].stringRepresentation) {}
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
        FeedView(feedProfileGetData: FeedProfileGetData(serverProfile: ServerProfileData().serverProfileSelection), feedScheduleGetEntries: FeedScheduleGetEntries(serverProfile: ServerProfile())).environmentObject(ServerProfileData())
    }
}
