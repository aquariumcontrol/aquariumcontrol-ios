//
//  AquariumControlApp.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.06.23.
//

import SwiftUI

@main
struct AquariumControlApp: App {
    @StateObject var topicNavigationModel = TopicNavigationModel()
    @StateObject var actionTopicData = ActionTopicData()
    @StateObject var setupTopicData = SetupTopicData()

    var body: some Scene {
        WindowGroup {
            TopicMenu(actionTopics: $actionTopicData.topics, setupTopics: $setupTopicData.topics).environmentObject(topicNavigationModel)
        }
    }
}
