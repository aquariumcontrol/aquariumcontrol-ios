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

struct MainView<ViewModelServerProfileData, ViewModelSummaryGetData>: View where
    ViewModelServerProfileData: ServerProfileDataProvider,
    ViewModelSummaryGetData: SummaryDataProvider {
    
    @State var topicNavigationModel = TopicNavigationModel()
    @State var actionTopicData = ActionTopicData()
    @State var setupTopicData = SetupTopicData()
    
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var summaryGetData: ViewModelSummaryGetData

    // Cached ViewModels to prevent render-storm re-instantiation
    @State private var cachedHeatingControl = HeatingGetControlData()
    @State private var cachedHeatingStats = HeatingGetDailyStatsData()
    @State private var cachedSchedule = ScheduleGetData()
    @State private var cachedVentilation = VentilationGetControlData(serverProfile: nil)
    @State private var cachedBalling = BallingGetDosingData()
    @State private var cachedFeedProfile = FeedProfileGetData()
    @State private var cachedFeedSchedule = FeedScheduleGetEntries()
    @State private var cachedRefill = RefillStateGetData()
    @State private var cachedTimeData = TimeDataSeriesGetData(serverProfile: nil)
    
    var body: some View {
        NavigationSplitView {
            VStack {
                Text("Selected profile: \(serverProfileData.serverProfileSelection?.name ?? "None")")
                
                if (serverProfileData.serverProfileSelection != nil) {
                    SummaryView(overviewGetData: summaryGetData)
                }
                
                TopicMenuView<ViewModelServerProfileData>(actionTopicData: actionTopicData, setupTopicData: setupTopicData)
                    .environment(serverProfileData)
            }
            .onTapGesture(count: 2) {
                Task { await summaryGetData.loadData() }
            }
            .refreshable {
                await summaryGetData.loadData()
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
                    initialDate: summaryGetData.tableData.timestamp
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Feed.rawValue) {
                FeedView<FeedProfileGetData, FeedScheduleGetEntries, ViewModelServerProfileData>(
                    feedProfileGetData: cachedFeedProfile,
                    feedScheduleGetEntries: cachedFeedSchedule,
                    initialDate: summaryGetData.tableData.timestamp
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Refill.rawValue) {
                RefillView<RefillStateGetData, ViewModelServerProfileData>(
                    refillStateGetData: cachedRefill,
                    initialDate: summaryGetData.tableData.timestamp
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

@MainActor
struct Main_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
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
                MainView<ServerProfileMockData, SummaryMockData>(summaryGetData: state.summaryMockData)
                    .environment(state.serverProfileMockData)
            }
        )
    }
    
    @MainActor
    struct MainPreviewState {
        var serverProfileMockData: ServerProfileMockData
        var summaryMockData: SummaryMockData
        
        init(isEmpty: Bool) {
            self.serverProfileMockData = ServerProfileMockData()
            self.summaryMockData = SummaryMockData.mock
        }
    }
}
#endif
