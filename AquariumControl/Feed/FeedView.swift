//
//  FeedView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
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
import SharedAquariumControl

/// A view that provides management and scheduling for feed profiles.
// [impl->SW_REQ__ios__ui_feed_manager]
struct FeedView<ViewModelFeedProfileData, ViewModelFeedScheduleData, ViewModelServerProfileData>: View
    where ViewModelFeedProfileData: FeedProfileDataProvider,
          ViewModelFeedScheduleData: FeedScheduleEntriesProvider,
          ViewModelServerProfileData: ServerProfileDataProvider
{
    /// The current server profile data.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    /// The data provider for feed profiles.
    var feedProfileGetData: ViewModelFeedProfileData
    /// The data provider for feed schedule entries.
    var feedScheduleGetEntries: ViewModelFeedScheduleData
    /// The initial date for the view's context.
    var initialDate: Date
    
    /// The start range for scheduling.
    @State private var startDateRange = Date()
    /// The selected date for execution.
    @State private var selectedExecutionDate = Date()
    
    /// Initializes the feed view with necessary data providers and an initial date.
    /// - Parameters:
    ///   - feedProfileGetData: The data provider for feed profiles.
    ///   - feedScheduleGetEntries: The data provider for feed schedule entries.
    ///   - initialDate: The initial date for the view.
    init(feedProfileGetData: ViewModelFeedProfileData,
         feedScheduleGetEntries: ViewModelFeedScheduleData,
         initialDate: Date) {
        self.feedProfileGetData = feedProfileGetData
        self.feedScheduleGetEntries = feedScheduleGetEntries
        self.initialDate = initialDate
    }
    
    /// The content and behavior of the view.
    var body: some View {
        
        @Bindable var provider = feedScheduleGetEntries
        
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
                    if provider.feedScheduleEntries.isEmpty {
                        Text("No scheduled entries")
                            .foregroundColor(.secondary)
                    } else {
                        ForEach($provider.feedScheduleEntries) { $entry in
                            NavigationLink(
                                destination: FeedScheduleRemoveEntryView<ViewModelFeedScheduleData, ViewModelServerProfileData>(
                                    feedScheduleEntry: $entry,
                                    feedScheduleGetEntries: feedScheduleGetEntries
                                )
                            ) {
                                Text("\(entry.stringRepresentation)")
                            }
                        }
                    }
                }

                // MARK: - 5. History
                Section("Feed history") {
                    NavigationLink(
                        destination: FeedHistoryView<PagedHistoryGetData<FeedEvent>, ViewModelServerProfileData>(
                            feedHistoryGetData: PagedHistoryGetData<FeedEvent>(
                                initialDate: initialDate,
                                fetchStartDate: {
                                    let repo = DependencyInjection.shared.feedHistoryRepository
                                    guard let startMs = try await repo.getHistoryStart() else { return nil }
                                    return Date(timeIntervalSince1970: Double(startMs.int64Value) / 1000.0)
                                },
                                fetchEventsForDate: { dateMs in
                                    let repo = DependencyInjection.shared.feedHistoryRepository
                                    let items = try await repo.getHistory(date: dateMs)
                                    return items.compactMap { $0 as? FeedHistoryLogEntry }.map(FeedEvent.init(event:))
                                }
                            )
                        )
                    ) {
                        Text("View feed events history")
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
    
    /// Loads all necessary data for the view asynchronously.
    private func loadAllData() async {
        // Run fetches in parallel for speed
        await withTaskGroup(of: Void.self) { group in
            group.addTask { await feedProfileGetData.loadData() }
            group.addTask { await feedScheduleGetEntries.loadData() }
        }
    }
}

#if DEBUG
import PreviewSnapshots

/// Previews for the `FeedView`.
@MainActor
struct Feed_Previews: PreviewProvider {
    /// The previews for the FeedView.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The state used for the previews.
    @MainActor
    struct FeedPreviewState {
        /// Mock data for feed profiles.
        var feedProfilesMockData = FeedProfilesMockData.mock
        /// Mock data for feed schedule entries.
        var feedScheduleEntriesMockData = FeedScheduleEntriesMockData()
        /// Mock data for the server profile.
        var serverProfileMockData = ServerProfileMockData()
    }

    /// The snapshots for testing and previewing the view.
    @MainActor
    static var snapshots: PreviewSnapshots<FeedPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "Feed - standard", state: FeedPreviewState())
            ],
            configure: { state in
                let calendar = Calendar(identifier: .gregorian)
                let fixedDate = calendar.date(from: DateComponents(year: 2024, month: 1, day: 1)) ?? Date()
                return FeedView<FeedProfilesMockData, FeedScheduleEntriesMockData, ServerProfileMockData>(feedProfileGetData: state.feedProfilesMockData, feedScheduleGetEntries: state.feedScheduleEntriesMockData, initialDate: fixedDate).environment(state.serverProfileMockData)
            }
        )
    }
}
#endif
