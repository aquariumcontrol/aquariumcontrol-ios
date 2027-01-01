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

/// The main view of the application, responsible for navigating between different sections.
// [impl->SW_REQ__ios__app_navigation_shell]
struct MainView<ViewModelServerProfileData, ViewModelOverviewGetData>: View where
    ViewModelServerProfileData: ServerProfileDataProvider,
    ViewModelOverviewGetData: OverviewDataProvider {
    
    /// The navigation model for topics.
    @State var topicNavigationModel = TopicNavigationModel()
    
    /// Data related to action topics.
    @State var actionTopicData = ActionTopicData()
    
    /// Data related to setup topics.
    @State var setupTopicData = SetupTopicData()
    
    /// The data provider for server profiles.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    
    /// The data provider for overview information.
    var overviewGetData: ViewModelOverviewGetData

    // Cached ViewModels to prevent render-storm re-instantiation
    
    /// Cached view model for heating control.
    @State private var cachedHeatingControl = HeatingGetControlData()
    
    /// Cached view model for heating statistics.
    @State private var cachedHeatingStats = HeatingGetDailyStatsData()
    
    /// Cached view model for schedule data.
    @State private var cachedSchedule = ScheduleGetData()
    
    /// Cached view model for ventilation control.
    @State private var cachedVentilation = VentilationGetControlData(serverProfile: nil)
    
    /// Cached view model for balling dosing data.
    @State private var cachedBalling = BallingGetDosingData()
    
    /// Cached view model for feed profile data.
    @State private var cachedFeedProfile = FeedProfileGetData()
    
    /// Cached view model for feed schedule entries.
    @State private var cachedFeedSchedule = FeedScheduleGetEntries()
    
    /// Cached view model for refill state data.
    @State private var cachedRefill = RefillStateGetData()
    
    /// Cached view model for time series data.
    @State private var cachedTimeData = TimeDataSeriesGetData(serverProfile: nil)
    
    /// The body of the main view.
    var body: some View {
        NavigationSplitView {
            VStack(spacing: 6) {
                Text("Selected profile: \(serverProfileData.serverProfileSelection?.name ?? "None")")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                if (serverProfileData.serverProfileSelection != nil) {
                    OverviewView(overviewGetData: overviewGetData)
                        .padding(.horizontal, 12)
                }
                
                TopicMenuView<ViewModelServerProfileData>(actionTopicData: actionTopicData, setupTopicData: setupTopicData)
                    .environment(serverProfileData)
            }
            .onTapGesture(count: 2) {
                Task { await overviewGetData.loadData() }
            }
            .refreshable {
                await overviewGetData.loadData()
            }
        }
        detail: {
            if (topicNavigationModel.selectedTopic?.name == SetupTopic.SelectController.rawValue) {
                ServerProfileSelectionMenuView<ViewModelServerProfileData>()
            }
            else if (topicNavigationModel.selectedTopic?.name == SetupTopic.Info.rawValue) {
                InfoView()
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.DisplayData.rawValue) {
                TimeDataSeriesView<TimeDataSeriesGetData, ViewModelServerProfileData>(
                    displayGetData: cachedTimeData
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Balling.rawValue) {
                BallingView<BallingGetDosingData, ViewModelServerProfileData>(
                    ballingDosingSetVals: cachedBalling,
                    initialDate: overviewGetData.tableData.timestamp
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Feed.rawValue) {
                FeedView<FeedProfileGetData, FeedScheduleGetEntries, ViewModelServerProfileData>(
                    feedProfileGetData: cachedFeedProfile,
                    feedScheduleGetEntries: cachedFeedSchedule,
                    initialDate: overviewGetData.tableData.timestamp
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Refill.rawValue) {
                RefillView<RefillStateGetData, ViewModelServerProfileData>(
                    refillStateGetData: cachedRefill,
                    initialDate: overviewGetData.tableData.timestamp
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Ventilation.rawValue) {
                VentilationView<VentilationGetControlData, ViewModelServerProfileData>(
                    ventilationGetControlData: cachedVentilation
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Heating.rawValue) {
                HeatingView<HeatingGetControlData, HeatingGetDailyStatsData, ViewModelServerProfileData>(
                    heatingGetControlData: cachedHeatingControl,
                    heatingGetDailyStatsData: cachedHeatingStats
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Schedule.rawValue) {
                ScheduleView<ScheduleGetData, ViewModelServerProfileData>(scheduleGetData: cachedSchedule)
            }
            else {
                VStack {
                    TopicDetailView(topic: topicNavigationModel.selectedTopic ?? Topic(name: "Select a menu entry.", image: ""))
                }
                .padding()
            }
        }
        .environment(topicNavigationModel)
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// A preview provider for `MainView`.
@MainActor
struct Main_Previews: PreviewProvider {
    /// The previews for `MainView`.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for the preview.
    @MainActor
    static var snapshots: PreviewSnapshots<MainPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Main - standard",
                    state: MainPreviewState(isEmpty: false)
                ),
                .init(
                    name: "Main - empty",
                    state: MainPreviewState(isEmpty: true)
                )
            ],
            configure: { state in
                MainView<ServerProfileMockData, OverviewMockData>(overviewGetData: state.overviewMockData)
                    .environment(state.serverProfileMockData)
            }
        )
    }
    
    /// The state for the `MainView` preview.
    @MainActor
    struct MainPreviewState {
        /// The mock server profile data.
        var serverProfileMockData: ServerProfileMockData
        
        /// The mock overview data.
        var overviewMockData: OverviewMockData
        
        /// Initializes the preview state.
        ///
        /// - Parameter isEmpty: A flag indicating if the state should be empty.
        init(isEmpty: Bool) {
            self.serverProfileMockData = ServerProfileMockData()
            self.overviewMockData = OverviewMockData.mock
        }
    }
}
#endif
