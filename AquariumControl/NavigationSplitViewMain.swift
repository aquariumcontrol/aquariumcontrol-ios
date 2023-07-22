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
                Overview()
                TopicMenu(actionTopics: $actionTopicData.topics, setupTopics: $setupTopicData.topics).environmentObject(topicNavigationModel).environmentObject(serverProfileData)
            }
        }
        detail:
        {
            if (topicNavigationModel.selectedTopic?.name == "Select Controller") {
                ServerProfileSelectionMenu().environmentObject(serverProfileData)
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

struct NavigationSplitViewMain_Previews: PreviewProvider {
    static var previews: some View {
        NavigationSplitViewMain()
    }
}

