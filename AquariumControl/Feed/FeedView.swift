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

/// Navigation wrapper identifying a feed profile selected for editing or scheduling.
private struct FeedProfileNavigationTarget: Hashable {
    let profile: FeedProfileContainer

    static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.profile.id == rhs.profile.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(profile.id)
    }
}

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
    /// The feed profile currently opened for modification.
    @State private var profileToEdit: FeedProfileNavigationTarget?
    /// The feed profile currently opened for scheduling.
    @State private var profileToSchedule: FeedProfileNavigationTarget?
    /// The ID of the feed profile currently being executed, if any.
    @State private var executingProfileId: Int?
    /// Alert state shown after executing a feed profile.
    @State private var executionAlert: ExecutionAlert?

    private enum ExecutionAlert: Identifiable {
        case success(String)
        case error(String)

        var id: String {
            switch self {
            case .success(let msg): return "success:\(msg)"
            case .error(let msg): return "error:\(msg)"
            }
        }
    }
    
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
                // MARK: - 1. Feed Profiles (Execute, Schedule & Edit)
                Section("Feed profiles") {
                    if feedProfileGetData.feedProfileData.isEmpty {
                        Text("No feed profiles")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(feedProfileGetData.feedProfileData) { feedProfile in
                            let isExecutingThis = executingProfileId == feedProfile.profileId

                            HStack(spacing: 8) {
                                Text(feedProfile.profileName)
                                    .font(.body)
                                    .foregroundStyle(.primary)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.8)

                                Spacer(minLength: 4)

                                HStack(spacing: 6) {
                                    Button {
                                        executeFeedProfile(feedProfile)
                                    } label: {
                                        Group {
                                            if isExecutingThis {
                                                ProgressView()
                                                    .controlSize(.mini)
                                            } else {
                                                Text("Execute")
                                                    .lineLimit(1)
                                            }
                                        }
                                        .font(.caption.weight(.semibold))
                                        .foregroundStyle(Color.green)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 6)
                                        .background(
                                            Capsule()
                                                .fill(Color.green.opacity(0.15))
                                        )
                                        .fixedSize()
                                    }
                                    .buttonStyle(.borderless)
                                    .disabled(executingProfileId != nil)
                                    .accessibilityLabel("Execute \(feedProfile.profileName)")

                                    Button {
                                        profileToSchedule = FeedProfileNavigationTarget(profile: feedProfile)
                                    } label: {
                                        Text("Schedule")
                                            .lineLimit(1)
                                            .font(.caption.weight(.semibold))
                                            .foregroundStyle(Color.accentColor)
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 6)
                                            .background(
                                                Capsule()
                                                    .fill(Color.accentColor.opacity(0.14))
                                            )
                                            .fixedSize()
                                    }
                                    .buttonStyle(.borderless)
                                    .accessibilityLabel("Schedule \(feedProfile.profileName)")

                                    Button {
                                        profileToEdit = FeedProfileNavigationTarget(profile: feedProfile)
                                    } label: {
                                        Image(systemName: "pencil")
                                            .font(.system(size: 13, weight: .semibold))
                                            .foregroundStyle(.secondary)
                                            .frame(width: 28, height: 28)
                                            .background(
                                                Circle()
                                                    .fill(Color(UIColor.tertiarySystemFill))
                                            )
                                    }
                                    .buttonStyle(.borderless)
                                    .accessibilityLabel("Edit \(feedProfile.profileName)")
                                }
                                .layoutPriority(1)
                            }
                            .padding(.vertical, 2)
                        }
                    }

                    NavigationLink(
                        destination: FeedProfileCreateNewView<ViewModelFeedProfileData, ViewModelServerProfileData>(
                            feedProfileGetData: feedProfileGetData
                        )
                    ) {
                        Label("Create new feed profile", systemImage: "plus.circle")
                            .foregroundStyle(Color.accentColor)
                    }
                }

                // MARK: - 2. Scheduled Entries (Removal)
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

                // MARK: - 3. History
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
            .navigationDestination(item: $profileToEdit) { target in
                FeedProfileModificationView<ViewModelServerProfileData>(
                    feedProfile: target.profile,
                    feedProfileGetData: feedProfileGetData
                )
            }
            .navigationDestination(item: $profileToSchedule) { target in
                FeedScheduleCreateNewEntryView<ViewModelServerProfileData, ViewModelFeedScheduleData>(
                    feedProfile: target.profile,
                    feedScheduleGetEntries: feedScheduleGetEntries,
                    startDateRange: $startDateRange,
                    selectedExecutionDate: selectedExecutionDate
                )
            }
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
            .alert(item: $executionAlert) { alert in
                switch alert {
                case .success(let message):
                    return Alert(
                        title: Text("Success"),
                        message: Text(message),
                        dismissButton: .default(Text("OK"))
                    )
                case .error(let message):
                    return Alert(
                        title: Text("Error"),
                        message: Text(message),
                        dismissButton: .cancel()
                    )
                }
            }
        }
    }
    
    // MARK: - Helpers
    
    /// Executes the selected feed profile immediately via the data provider.
    private func executeFeedProfile(_ feedProfile: FeedProfileContainer) {
        executingProfileId = feedProfile.profileId
        Task {
            do {
                try await feedProfileGetData.executeProfile(profileId: feedProfile.profileId)
                executionAlert = .success("Execution command sent for '\(feedProfile.profileName)'.")
            } catch {
                executionAlert = .error(error.localizedDescription)
            }
            executingProfileId = nil
        }
    }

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
