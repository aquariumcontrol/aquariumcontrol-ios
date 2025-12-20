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

struct MainView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @StateObject var topicNavigationModel = TopicNavigationModel()
    @StateObject var actionTopicData = ActionTopicData()
    @StateObject var setupTopicData = SetupTopicData()
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    
    var body: some View {
        NavigationSplitView {
            VStack {
                Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
                if (serverProfileData.serverProfileSelection != nil) {
                    let summaryGetData = SummaryGetData(serverProfile : serverProfileData.serverProfileSelection!);
                    
                    SummaryView(overviewGetData: summaryGetData).onAppear {
                        // Pass the instance to the singleton to that WatchOS can trigger data update
                        WatchConnectivityManager.shared.summaryGetData = summaryGetData
                    }
                }
                TopicMenuView<ViewModelServerProfileData>(actionTopicData: actionTopicData, setupTopicData: setupTopicData)
                    .environmentObject(topicNavigationModel)
                    .environmentObject(serverProfileData)
            }
            // double tap
            .onTapGesture(count: 2) {
                if let serverProfile = serverProfileData.serverProfileSelection {
                    // Force a refresh of SummaryGetData
                    serverProfileData.serverProfileSelection = nil
                    serverProfileData.serverProfileSelection = serverProfile
                }
            }
            .refreshable {
                if let serverProfile = serverProfileData.serverProfileSelection {
                    // Force a refresh of SummaryGetData
                    serverProfileData.serverProfileSelection = nil
                    serverProfileData.serverProfileSelection = serverProfile
                }
            }
        }
        detail:
        {
            if (topicNavigationModel.selectedTopic?.name == SetupTopic.SelectController.rawValue) {
                ServerProfileSelectionMenuView<ViewModelServerProfileData>()
            }
            else if (topicNavigationModel.selectedTopic?.name == SetupTopic.Info.rawValue) {
                InfoView()
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.DisplayData.rawValue) {
                TimeDataSeriesView<TimeDataSeriesGetData, ViewModelServerProfileData>(displayGetData: TimeDataSeriesGetData(serverProfile: serverProfileData.serverProfileSelection!))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Refill.rawValue) {
                RefillView<ViewModelServerProfileData>()
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Balling.rawValue) {
                BallingView<BallingGetDosingData, ServerProfileData>(ballingDosingSetVals: BallingGetDosingData(serverProfile: serverProfileData.serverProfileSelection))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Feed.rawValue) {
                let feedProfileGetData = FeedProfileGetData(serverProfile: serverProfileData.serverProfileSelection)
                FeedView<FeedProfileGetData, FeedScheduleGetEntries, ServerProfileData>(feedProfileGetData: feedProfileGetData, feedScheduleGetEntries: FeedScheduleGetEntries(serverProfile: serverProfileData.serverProfileSelection))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Heating.rawValue) {
                HeatingView(heatingGetControlData: HeatingGetControlData(serverProfile: serverProfileData.serverProfileSelection), heatingGetDailyStatsData: HeatingGetDailyStatsData(serverProfile: serverProfileData.serverProfileSelection))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Ventilation.rawValue) {
                VentilationView(ventilationGetControlData: VentilationGetControlData(serverProfile: serverProfileData.serverProfileSelection))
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

struct Main_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<MainPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Main - standard",
                    state: MainPreviewState()
                )
            ],
            configure: { state in
                MainView<ServerProfileMockData>().environmentObject(ServerProfileMockData())
            }
        )
    }
    
    struct MainPreviewState {
        var dummy = Int(0)
    }
}
#endif
