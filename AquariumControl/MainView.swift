//
//  NavigationSplitViewMain.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.07.23.
//

import PreviewSnapshots
import SwiftUI

struct MainView: View {
    @StateObject var topicNavigationModel = TopicNavigationModel()
    @StateObject var actionTopicData = ActionTopicData()
    @StateObject var setupTopicData = SetupTopicData()
    @EnvironmentObject var serverProfileData: ServerProfileData
    
    var body: some View {
        NavigationSplitView {
            VStack {
                Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
                if (serverProfileData.serverProfileSelection != nil) {
                    SummaryView(overviewGetData: SummaryGetData(serverProfile : serverProfileData.serverProfileSelection!))
                }
                TopicMenuView(actionTopics: $actionTopicData.topics, setupTopics: $setupTopicData.topics).environmentObject(topicNavigationModel)
            }
        }
        detail:
        {
            if (topicNavigationModel.selectedTopic?.name == SetupTopic.SelectController.rawValue) {
                ServerProfileSelectionMenuView()
            }
            else if (topicNavigationModel.selectedTopic?.name == SetupTopic.Info.rawValue) {
                InfoView()
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.DisplayData.rawValue) {
                TimeDataSeriesView(displayGetData: TimeDataSeriesGetData(serverProfile: serverProfileData.serverProfileSelection!))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Refill.rawValue) {
                RefillView()
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Balling.rawValue) {
                BallingView(ballingDosingSetVals: BallingGetDosingData(serverProfile: serverProfileData.serverProfileSelection))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Feed.rawValue) {
                let feedProfileGetData = FeedProfileGetData(serverProfile: serverProfileData.serverProfileSelection)
                FeedView(feedProfileGetData: feedProfileGetData, feedScheduleGetEntries: FeedScheduleGetEntries(serverProfile: serverProfileData.serverProfileSelection))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Heating.rawValue) {
                HeatingView(heatingGetControlData: HeatingGetControlData(serverProfile: serverProfileData.serverProfileSelection), heatingGetDailyStatsData: HeatingGetDailyStatsData(serverProfile: serverProfileData.serverProfileSelection))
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
                MainView().environmentObject(ServerProfileData())
            }
        )
    }
    
    struct MainPreviewState {
        var dummy = Int(0)
    }
}


