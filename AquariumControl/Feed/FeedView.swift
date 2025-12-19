//
//  FeedView.swift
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
    
    // State for scheduling dates
    @State private var startDateRange = Date()
    @State private var selectedExecutionDate = Date()
    
    init(feedProfileGetData: ViewModelFeedProfileData,
         feedScheduleGetEntries: ViewModelFeedScheduleData) {
        self.feedProfileGetData = feedProfileGetData
        self.feedScheduleGetEntries = feedScheduleGetEntries
    }
    
    var body: some View {
        NavigationStack {
            List {
                // MARK: - 1. Modification
                Section("Feed profile modification") {
                    ForEach(feedProfileGetData.feedProfileData) { feedProfile in
                        NavigationLink(
                            destination: FeedProfileModificationView<ViewModelServerProfileData>(
                                feedProfile: feedProfile,
                                feedProfileGetData: feedProfileGetData
                            )
                        ) {
                            Text(feedProfile.profileName)
                        }
                    }
                }
                
                // MARK: - 2. Creation
                NavigationLink(
                    destination: FeedProfileCreateNewView<ViewModelFeedProfileData, ViewModelServerProfileData>(
                        feedProfileGetData: feedProfileGetData
                    )
                ) {
                    Text("Create new feed profile")
                        .foregroundColor(.blue)
                }
                
                // MARK: - 3. Scheduling
                Section("Feed profile scheduling") {
                    ForEach(feedProfileGetData.feedProfileData) { feedProfile in
                        NavigationLink(
                            destination: FeedScheduleCreateNewEntryView<ViewModelServerProfileData, ViewModelFeedScheduleData>(
                                feedProfile: feedProfile,
                                feedScheduleGetEntries: feedScheduleGetEntries,
                                startDateRange: $startDateRange,
                                selectedExecutionDate: selectedExecutionDate
                            )
                        ) {
                            Text(feedProfile.profileName)
                        }
                    }
                }

                // MARK: - 4. Scheduled Entries (Removal)
                Section("Feed schedule entries") {
                    if feedScheduleGetEntries.feedScheduleEntries.isEmpty {
                        Text("No scheduled entries")
                            .foregroundColor(.secondary)
                    } else {
                        ForEach($feedScheduleGetEntries.feedScheduleEntries) { $entry in
                            NavigationLink(
                                destination: FeedScheduleRemoveEntryView<ViewModelFeedScheduleData, ViewModelServerProfileData>(
                                    feedScheduleEntry: $entry,
                                    feedScheduleGetEntries: feedScheduleGetEntries
                                )
                            ) {
                                Text(entry.stringRepresentation)
                            }
                        }
                    }
                }

                // MARK: - 5. History
                Section("Feed history") {
                    NavigationLink(
                        destination: FeedHistoryView(
                            feedHistoryGetData: FeedHistoryGetData(
                                serverProfile: serverProfileData.serverProfileSelection,
                                scope: .Day
                            ),
                            scope: .Day
                        )
                    ) {
                        Text("View feed events of last 24h")
                    }
                    
                    NavigationLink(
                        destination: FeedHistoryView(
                            feedHistoryGetData: FeedHistoryGetData(
                                serverProfile: serverProfileData.serverProfileSelection,
                                scope: .Week
                            ),
                            scope: .Week
                        )
                    ) {
                        Text("View feed events of last 7 days")
                    }
                }
            }
            .navigationTitle("Feed Control")
            // Load data when view appears
            .onAppear {
                Task {
                    await loadAllData()
                }
            }
            // Native Pull-to-Refresh
            .refreshable {
                await loadAllData()
            }
        }
    }
    
    // MARK: - Helpers
    
    private func loadAllData() async {
        // Run fetches in parallel for speed
        await withTaskGroup(of: Void.self) { group in
            group.addTask { await feedProfileGetData.loadData() }
            group.addTask { await feedScheduleGetEntries.loadData() }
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
