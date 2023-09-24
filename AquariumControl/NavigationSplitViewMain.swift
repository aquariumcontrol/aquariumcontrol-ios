//
//  NavigationSplitViewMain.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.07.23.
//

import SwiftUI

struct NavigationSplitViewMain: View {
    @StateObject var topicNavigationModel = TopicNavigationModel()
    @StateObject var actionTopicData = ActionTopicData()
    @StateObject var setupTopicData = SetupTopicData()
    @EnvironmentObject var serverProfileData: ServerProfileData
    
    var body: some View {
        NavigationSplitView {
            VStack {
                Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
                if (serverProfileData.serverProfileSelection != nil) {
                    Overview(overviewGetData: OverviewGetData(serverProfile : serverProfileData.serverProfileSelection!))
                }
                TopicMenu(actionTopics: $actionTopicData.topics, setupTopics: $setupTopicData.topics).environmentObject(topicNavigationModel)
            }
        }
        detail:
        {
            if (topicNavigationModel.selectedTopic?.name == SetupTopic.SelectController.rawValue) {
                ServerProfileSelectionMenu()
            }
            else if (topicNavigationModel.selectedTopic?.name == SetupTopic.Info.rawValue) {
                InfoScreen()
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.DisplayData.rawValue) {
                Display(displayGetData: DisplayGetData(serverProfile: serverProfileData.serverProfileSelection!))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.RefillControl.rawValue) {
                RefillControl()
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.BallingControl.rawValue) {
                BallingControl(ballingDosingSetVals: BallingGetDosingData(serverProfile: serverProfileData.serverProfileSelection))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.FeedControl.rawValue) {
                FeedControl(feedProfileGetData: FeedProfileGetData(serverProfile: serverProfileData.serverProfileSelection), feedScheduleGetEntries: FeedScheduleGetEntries(serverProfile: serverProfileData.serverProfileSelection))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Heating.rawValue) {
                HeatingControl(heatingGetControlData: HeatingGetControlData(serverProfile: serverProfileData.serverProfileSelection), heatingGetDailyStatsData: HeatingGetDailyStatsData(serverProfile: serverProfileData.serverProfileSelection))
            }
            else if (topicNavigationModel.selectedTopic?.name == ActionTopic.Schedule.rawValue) {
                Schedule(scheduleGetData: ScheduleGetData(serverProfile: serverProfileData.serverProfileSelection))
            }
            else {
                VStack {
                    TopicDetail(topic: topicNavigationModel.selectedTopic ?? Topic(name: "Select a menu entry.", image: ""))
                }
                .padding()
            }
        }
    }
}



