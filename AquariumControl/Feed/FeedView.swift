//
//  FeedControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import SwiftUI

struct FeedView<ViewModelFeedProfileData, ViewModelFeedScheduleData>: View where ViewModelFeedProfileData: FeedProfileDataProvider, ViewModelFeedScheduleData: FeedScheduleEntriesProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var feedProfileGetData: ViewModelFeedProfileData
    @ObservedObject var feedScheduleGetEntries: ViewModelFeedScheduleData
    
    private let dateFormatter: DateFormatter

    init(feedProfileGetData: ViewModelFeedProfileData,
        feedScheduleGetEntries: ViewModelFeedScheduleData) {
        print("FeedView initializer")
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
                            // SwiftUI does not allow passing abstract types into view
                            let feedProfile = feedProfileGetData.feedProfileData[profileIdx]
                            if feedProfile is FeedProfile {
                                NavigationLink(destination: FeedProfileModificationView(feedProfile: feedProfile as! FeedProfile, feedProfileGetData: feedProfileGetData)) {
                                    Button("\(feedProfile.profileName)") {}
                                }
                            }
                            if feedProfile is FeedProfileMockData {
                                NavigationLink(destination: FeedProfileModificationView(feedProfile: feedProfile as! FeedProfileMockData, feedProfileGetData: feedProfileGetData as! FeedProfilesMockData)) {
                                    Button("\(feedProfile.profileName)") {}
                                }
                            }
                        }
                    }
                    NavigationLink(destination: FeedProfileCreateNewView(feedProfileGetData: feedProfileGetData)) {
                        Button("Create new feed profile") {}
                    }
                    Section("Feed profile scheduling") {
                        ForEach(feedProfileGetData.feedProfileData.indices, id:\.self) { profileIdx in
                            // SwiftUI does not allow passing abstract types into view
                            let feedProfile = feedProfileGetData.feedProfileData[profileIdx]
                            NavigationLink(destination: FeedScheduleCreateNewEntryView(feedProfile: feedProfile)) {
                                Button("\(feedProfile.profileName)") {}
                            }
                        }
                    }

                    Section("Feed schedule entries") {
                        ForEach(feedScheduleGetEntries.feedScheduleEntries.indices, id:\.self) { profileIdx in
                            // SwiftUI does not allow passing abstract types into view
                            if feedScheduleGetEntries is FeedScheduleGetEntries {
                                NavigationLink(destination: FeedScheduleRemoveEntryView(feedScheduleEntry: $feedScheduleGetEntries.feedScheduleEntries[profileIdx], feedScheduleGetEntries: feedScheduleGetEntries as! FeedScheduleGetEntries)) {
                                    Button(feedScheduleGetEntries.feedScheduleEntries[profileIdx].stringRepresentation) {}
                                }
                            }
                            if feedScheduleGetEntries is FeedScheduleEntriesMockData {
                                NavigationLink(destination: FeedScheduleRemoveEntryView(feedScheduleEntry: $feedScheduleGetEntries.feedScheduleEntries[profileIdx], feedScheduleGetEntries: feedScheduleGetEntries as! FeedScheduleEntriesMockData)) {
                                    Button(feedScheduleGetEntries.feedScheduleEntries[profileIdx].stringRepresentation) {}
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
         
        Text("Test")
    }
}

struct FeedControl_Previews: PreviewProvider {
    static var previews: some View {
        let feedProfilesMockData = FeedProfilesMockData()
        let feedScheduleEntriesMockData = FeedScheduleEntriesMockData()
        
        FeedView(feedProfileGetData: feedProfilesMockData, feedScheduleGetEntries: feedScheduleEntriesMockData).environmentObject(ServerProfileData())

        Text("Test")
    }
}
