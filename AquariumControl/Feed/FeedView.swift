//
//  FeedView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import SwiftUI

struct FeedView<ViewModelFeedProfileData, ViewModelFeedScheduleData, ViewModelServerProfileData>: View
    where ViewModelFeedProfileData: FeedProfileDataProvider,
          ViewModelFeedScheduleData: FeedScheduleEntriesProvider,
          ViewModelServerProfileData: ServerProfileDataProvider
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var feedProfileGetData: ViewModelFeedProfileData
    var feedScheduleGetEntries: ViewModelFeedScheduleData
    
    // State for scheduling dates
    @State private var startDateRange = Date()
    @State private var selectedExecutionDate = Date()
    
    init(feedProfileGetData: ViewModelFeedProfileData,
         feedScheduleGetEntries: ViewModelFeedScheduleData) {
        self.feedProfileGetData = feedProfileGetData
        self.feedScheduleGetEntries = feedScheduleGetEntries
    }
    
    var body: some View {
        
        @Bindable
        var feedScheduleGetEntries = feedScheduleGetEntries
        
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
                        destination: FeedHistoryView<FeedHistoryGetData, ViewModelServerProfileData>(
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
                        destination: FeedHistoryView<FeedHistoryGetData, ViewModelServerProfileData>(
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
            .navigationTitle("Feed")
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

@MainActor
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
                FeedView<FeedProfilesMockData, FeedScheduleEntriesMockData, ServerProfileMockData>(feedProfileGetData: state.feedProfilesMockData, feedScheduleGetEntries: state.feedScheduleEntriesMockData).environment(state.serverProfileMockData)
            }
        )
    }
    
    @MainActor
    struct FeedPreviewState {
        var feedProfilesMockData = FeedProfilesMockData.mock
        var feedScheduleEntriesMockData = FeedScheduleEntriesMockData()
        var serverProfileMockData = ServerProfileMockData()
    }
}
#endif
