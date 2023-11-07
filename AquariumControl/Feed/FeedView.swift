//
//  FeedControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import PreviewSnapshots
import SwiftUI

struct FeedView<ViewModelFeedProfileData, ViewModelFeedScheduleData>: View where ViewModelFeedProfileData: FeedProfileDataProvider, ViewModelFeedScheduleData: FeedScheduleEntriesProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var feedProfileGetData: ViewModelFeedProfileData
    @ObservedObject var feedScheduleGetEntries: ViewModelFeedScheduleData
    @State var startDateRange = Date()
    @State var selectedExecutionDate = Date()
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
                            NavigationLink(
                                destination: FeedScheduleCreateNewEntryView(
                                    feedProfile: feedProfile,
                                    startDateRange: $startDateRange,
                                    selectedExecutionDate: selectedExecutionDate)
                            ) {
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
                        NavigationLink(destination: FeedHistoryView(feedHistoryGetData: FeedHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Day), scope: HistoryScope.Day)) {
                            Button("View feed events of last 24h") {}
                        }
                        NavigationLink(destination: FeedHistoryView(feedHistoryGetData: FeedHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Week), scope: HistoryScope.Week)) {
                            Button("View feed events of last 7 days") {}
                        }
                    }
                }
            }
            .navigationTitle("Feed Control")
        }         
    }
}

struct Feed_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "Feed - standard", state: FeedPreviewState())
            ],
            configure: { state in
                FeedView(feedProfileGetData: state.feedProfilesMockData, feedScheduleGetEntries: state.feedScheduleEntriesMockData).environmentObject(ServerProfileData())
            }
        )
    }
    
    struct FeedPreviewState {
        var feedProfilesMockData = FeedProfilesMockData()
        var feedScheduleEntriesMockData = FeedScheduleEntriesMockData()
    }
}
