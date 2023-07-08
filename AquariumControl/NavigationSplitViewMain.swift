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
    @StateObject var controllerSelectionNavigationModel = ControllerSelectionNavigationModel()
    @StateObject var controllerSelectionData = ControllerSelectionData()

    var body: some View {
        NavigationSplitView {
            TopicMenu(actionTopics: $actionTopicData.topics, setupTopics: $setupTopicData.topics).environmentObject(topicNavigationModel).environmentObject(controllerSelectionNavigationModel)
        }
        detail:
        {
            if (topicNavigationModel.selectedTopic?.name == "Select Controller") {
                ControllerSelectionMenu(controllers: $controllerSelectionData.controllerSelections).environmentObject(controllerSelectionNavigationModel)
                    .environmentObject(controllerSelectionData)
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

