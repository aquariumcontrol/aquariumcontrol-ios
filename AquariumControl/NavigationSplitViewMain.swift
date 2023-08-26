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
                TopicMenu(actionTopics: $actionTopicData.topics, setupTopics: $setupTopicData.topics).environmentObject(topicNavigationModel).environmentObject(serverProfileData)
            }
        }
        detail:
        {
            if (topicNavigationModel.selectedTopic?.name == Constants.SetupTopicSelectController) {
                ServerProfileSelectionMenu().environmentObject(serverProfileData)
            }
            else if (topicNavigationModel.selectedTopic?.name == Constants.ActionTopicDisplayData) {
                Display(displayGetData: DisplayGetData(serverProfile: serverProfileData.serverProfileSelection!), serverProfileData: serverProfileData)
            }
            else if (topicNavigationModel.selectedTopic?.name == Constants.ActionTopicRefillControl) {
                RefillControl(serverProfileData: serverProfileData)
            }
            else if (topicNavigationModel.selectedTopic?.name == Constants.ActionTopicBallingControl) {
                BallingControl(serverProfileData: serverProfileData, ballingDosingSetVals: BallingGetDosingData(serverProfile: serverProfileData.serverProfileSelection))
            }
            else {
                VStack {
                    TopicDetail(topic: topicNavigationModel.selectedTopic ?? Topic(name: "Select", image: ""))
                }
                .padding()
            }
        }
    }
}



