//
//  MainView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.07.23.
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

struct MainView<ViewModelServerProfileData, ViewModelSummaryGetData>: View where
    ViewModelServerProfileData: ServerProfileDataProvider,
    ViewModelSummaryGetData: SummaryDataProvider {
    
    @StateObject var topicNavigationModel = TopicNavigationModel()
    @StateObject var actionTopicData = ActionTopicData()
    @StateObject var setupTopicData = SetupTopicData()
    
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @ObservedObject var summaryGetData: ViewModelSummaryGetData
    
    var body: some View {
        NavigationSplitView {
            VStack {
                Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
                
                if (serverProfileData.serverProfileSelection != nil) {
                    // 2. Use the passed-in summaryGetData property
                    SummaryView(overviewGetData: summaryGetData).onAppear {
                        // Maintain WatchOS singleton compatibility if possible
                        WatchConnectivityManager.shared.summaryGetData = summaryGetData as? SummaryGetData
                    }
                }
                
                TopicMenuView<ViewModelServerProfileData>(actionTopicData: actionTopicData, setupTopicData: setupTopicData)
                    .environmentObject(topicNavigationModel)
                    .environmentObject(serverProfileData)
            }
            .onTapGesture(count: 2) {
                // 3. Trigger direct data refresh
                Task { await summaryGetData.loadData() }
            }
            .refreshable {
                // 4. Use the protocol-defined loadData() for pull-to-refresh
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
                    displayGetData: TimeDataSeriesGetData(serverProfile: serverProfileData.serverProfileSelection)
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Balling.rawValue) {
                BallingView<BallingGetDosingData, ViewModelServerProfileData>(
                    ballingDosingSetVals: BallingGetDosingData(serverProfile: serverProfileData.serverProfileSelection)
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Feed.rawValue) {
                FeedView<FeedProfileGetData, FeedScheduleGetEntries, ViewModelServerProfileData>(
                    feedProfileGetData: FeedProfileGetData(serverProfile: serverProfileData.serverProfileSelection),
                    feedScheduleGetEntries: FeedScheduleGetEntries(serverProfile: serverProfileData.serverProfileSelection)
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Refill.rawValue) {
                RefillView<ViewModelServerProfileData>()
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Ventilation.rawValue) {
                VentilationView<VentilationGetControlData>(
                    ventilationGetControlData: VentilationGetControlData(serverProfile: serverProfileData.serverProfileSelection)
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Heating.rawValue) {
                HeatingView(
                    heatingGetControlData: HeatingGetControlData(serverProfile: serverProfileData.serverProfileSelection),
                    heatingGetDailyStatsData: HeatingGetDailyStatsData(serverProfile: serverProfileData.serverProfileSelection)
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Schedule.rawValue) {
                ScheduleView(scheduleGetData: ScheduleGetData(serverProfile: serverProfileData.serverProfileSelection))
            }
            else {
                VStack {
                    TopicDetailView(topic: topicNavigationModel.selectedTopic ?? Topic(name: "Select a menu entry.", image: ""))
                }
                .padding()
            }
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct Main_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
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
                // 5. Pass both mock types and the mock summary instance
                MainView<ServerProfileMockData, SummaryMockData>(summaryGetData: state.summaryMockData)
                    .environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    @MainActor
    struct MainPreviewState {
        var serverProfileMockData: ServerProfileMockData
        var summaryMockData: SummaryMockData // 6. Added to state
        
        init(isEmpty: Bool) {
            self.serverProfileMockData = ServerProfileMockData()
            // 7. Initialize with the fixed-date mock data
            self.summaryMockData = SummaryMockData.mock
            
            if !isEmpty {
                serverProfileMockData.addProfile(
                    name: "mock",
                    address: "server.mock.com",
                    port: "80",
                    user: "mockUser",
                    pass: "mockPassword",
                    isDefault: true
                )
            }
        }
    }
}
#endif
