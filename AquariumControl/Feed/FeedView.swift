//
//  FeedControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import SwiftUI

struct FeedView<ViewModelFeedProfileData, ViewModelFeedScheduleData, ViewModelServerProfileData>: View
    where ViewModelFeedProfileData: FeedProfileDataProvider,
          ViewModelFeedScheduleData: FeedScheduleEntriesProvider,
          ViewModelServerProfileData: ServerProfileDataProvider
{
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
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
                                NavigationLink(
                                    destination: FeedProfileModificationView<FeedProfile, ViewModelServerProfileData>(
                                        feedProfile: feedProfile as! FeedProfile,
                                        feedProfileGetData: feedProfileGetData as! FeedProfileGetData
                                    )
                                ) {
                                    Button("\(feedProfile.profileName)") {}
                                }
                            }
                            #if DEBUG && canImport(PreviewSnapshots)
                            if feedProfile is FeedProfileMockData {
                                NavigationLink(
                                    destination: FeedProfileModificationView<FeedProfileMockData, ViewModelServerProfileData>(
                                        feedProfile: feedProfile as! FeedProfileMockData,
                                        feedProfileGetData: feedProfileGetData as! FeedProfilesMockData
                                    )
                                ) {
                                    Button("\(feedProfile.profileName)") {}
                                }
                            }
                            #endif
                        }
                    }
                    // adding new server profile
                    NavigationLink(destination: FeedProfileCreateNewView<ViewModelFeedProfileData, ViewModelServerProfileData>(feedProfileGetData: feedProfileGetData)) {
                        Button("Create new feed profile") {}
                    }
                    
                    Section("Feed profile scheduling") {
                        ForEach(feedProfileGetData.feedProfileData.indices, id:\.self) { profileIdx in
                            // SwiftUI does not allow passing abstract types into view
                            let feedProfile = feedProfileGetData.feedProfileData[profileIdx]
                            
                            NavigationLink(
                                destination: FeedScheduleCreateNewEntryView<ViewModelServerProfileData, ViewModelFeedScheduleData>(
                                    feedProfile: feedProfile,
                                    feedScheduleGetEntries: feedScheduleGetEntries,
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
                                NavigationLink(
                                    destination: FeedScheduleRemoveEntryView<FeedScheduleGetEntries, ViewModelServerProfileData>(
                                        feedScheduleEntry: $feedScheduleGetEntries.feedScheduleEntries[profileIdx],
                                        feedScheduleGetEntries: feedScheduleGetEntries as! FeedScheduleGetEntries
                                    )
                                ) {
                                    Button(feedScheduleGetEntries.feedScheduleEntries[profileIdx].stringRepresentation) {}
                                }
                            }
                            #if DEBUG && canImport(PreviewSnapshots)
                            if feedScheduleGetEntries is FeedScheduleEntriesMockData {
                                NavigationLink(
                                    destination: FeedScheduleRemoveEntryView<FeedScheduleEntriesMockData, ViewModelServerProfileData>(
                                        feedScheduleEntry: $feedScheduleGetEntries.feedScheduleEntries[profileIdx],
                                        feedScheduleGetEntries: feedScheduleGetEntries as! FeedScheduleEntriesMockData)
                                ) {
                                    Button(feedScheduleGetEntries.feedScheduleEntries[profileIdx].stringRepresentation) {}
                                }
                            }
                            #endif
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
        .refreshable {
            if let serverProfile = serverProfileData.serverProfileSelection {
                // Force a refresh of HeatingControlDataProvider, HeatingDailyStatsDataProvider
                serverProfileData.serverProfileSelection = nil
                serverProfileData.serverProfileSelection = serverProfile
            }
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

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
                FeedView<FeedProfilesMockData, FeedScheduleEntriesMockData, ServerProfileMockData>(feedProfileGetData: state.feedProfilesMockData, feedScheduleGetEntries: state.feedScheduleEntriesMockData).environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    struct FeedPreviewState {
        var feedProfilesMockData = FeedProfilesMockData()
        var feedScheduleEntriesMockData = FeedScheduleEntriesMockData()
        var serverProfileMockData = ServerProfileMockData()
    }
}
#endif
