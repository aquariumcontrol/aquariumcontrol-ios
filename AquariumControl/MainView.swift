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
import SharedAquariumControl

struct MainView<ViewModelServerProfileData, ViewModelSummaryGetData>: View where
    ViewModelServerProfileData: ServerProfileDataProvider,
    ViewModelSummaryGetData: SummaryDataProvider {
    
    @State var topicNavigationModel = TopicNavigationModel()
    @State var actionTopicData = ActionTopicData()
    @State var setupTopicData = SetupTopicData()
    
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var summaryGetData: ViewModelSummaryGetData
    
    var body: some View {
        NavigationSplitView {
            VStack {
                Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
                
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
                    displayGetData: TimeDataSeriesGetData(serverProfile: serverProfileData.serverProfileSelection)
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Balling.rawValue) {
                BallingView<BallingGetDosingData, ViewModelServerProfileData>(
                    ballingDosingSetVals: BallingGetDosingData(serverProfile: serverProfileData.serverProfileSelection),
                    initialDate: summaryGetData.tableData.timestamp
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Feed.rawValue) {
                FeedView<FeedProfileGetData, FeedScheduleGetEntries, ViewModelServerProfileData>(
                    feedProfileGetData: FeedProfileGetData(serverProfile: serverProfileData.serverProfileSelection),
                    feedScheduleGetEntries: FeedScheduleGetEntries(serverProfile: serverProfileData.serverProfileSelection),
                    initialDate: summaryGetData.tableData.timestamp
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Refill.rawValue) {
                RefillView<RefillStateGetData, ViewModelServerProfileData>(
                    refillStateGetData: RefillStateGetData(serverProfile: serverProfileData.serverProfileSelection),
                    initialDate: summaryGetData.tableData.timestamp
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Ventilation.rawValue) {
                VentilationView<VentilationGetControlData, ViewModelServerProfileData>(
                    ventilationGetControlData: VentilationGetControlData(serverProfile: serverProfileData.serverProfileSelection)
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Heating.rawValue) {
                HeatingView<HeatingGetControlData, HeatingGetDailyStatsData, ViewModelServerProfileData>(
                    heatingGetControlData: HeatingGetControlData(serverProfile: serverProfileData.serverProfileSelection),
                    heatingGetDailyStatsData: HeatingGetDailyStatsData(serverProfile: serverProfileData.serverProfileSelection)
                )
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Schedule.rawValue) {
                ScheduleView<ScheduleGetData, ViewModelServerProfileData>(scheduleGetData: ScheduleGetData())
            }
            else {
                VStack {
                    TopicDetailView(topic: topicNavigationModel.selectedTopic ?? Topic(name: "Select a menu entry.", image: ""))
                }
                .padding()
            }
        }
        .environment(topicNavigationModel)
        .task(id: serverProfileData.serverProfileSelection?.id) {
            syncSelection()
        }
    }

    private func syncSelection() {
        guard let selection = serverProfileData.serverProfileSelection else { 
            print("MainView: syncSelection - No selection to sync")
            return 
        }
        print("MainView: syncSelection - Profile: \(selection.profileName ?? "nil") Address: \(selection.serverAddress ?? "nil")")
        let controllerProfile = SharedAquariumControl.ControllerProfile(
            id: 0,
            name: selection.profileName ?? "",
            address: selection.serverAddress ?? "",
            port: Int32(selection.port),
            user: selection.userName ?? "",
            password: selection.passWord ?? ""
        )
        print("MainView: syncSelection - Updating SessionManager with \(controllerProfile.address):\(controllerProfile.port)")
        DependencyInjection.shared.sessionManager.updateSelectedControllerProfile(controllerProfile: controllerProfile)
        print("MainView: syncSelection - SessionManager update called")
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
                MainView<ServerProfileMockData, SummaryMockData>(summaryGetData: state.summaryMockData)
                    .environment(\.managedObjectContext, state.serverProfileMockData.viewContext)
                    .environment(state.serverProfileMockData)
            }
        )
    }
    
    @MainActor
    struct MainPreviewState {
        var serverProfileMockData: ServerProfileMockData
        var summaryMockData: SummaryMockData // 6. Added to state
        
        init(isEmpty: Bool) {
            self.serverProfileMockData = ServerProfileMockData()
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
