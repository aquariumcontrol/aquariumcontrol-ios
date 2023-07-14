//
//  NavigationSplitViewMain.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.07.23.
//

import SwiftUI

struct NavigationSplitViewMain: View {
    @Environment(\.managedObjectContext) var managedObjectContext
    @StateObject var topicNavigationModel = TopicNavigationModel()
    @StateObject var actionTopicData = ActionTopicData()
    @StateObject var setupTopicData = SetupTopicData()
    @StateObject var serverProfileSelectionNavigationModel = ServerProfileSelectionNavigationModel()

    var body: some View {
        NavigationSplitView {
            TopicMenu(actionTopics: $actionTopicData.topics, setupTopics: $setupTopicData.topics).environmentObject(topicNavigationModel).environmentObject(serverProfileSelectionNavigationModel)
        }
        detail:
        {
            if (topicNavigationModel.selectedTopic?.name == "Select Controller") {
                ServerProfileSelectionMenu().environmentObject(serverProfileSelectionNavigationModel)
                    //.environmentObject(serverProfileSelectionData)
                    //.environmentObject(serverProfileDataController.container.viewContext)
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

