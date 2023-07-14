//
//  ContentView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.06.23.
//

import SwiftUI

struct Topic : Identifiable, Hashable {
    let name: String
    let image: String
    let id = UUID()
}

class TopicNavigationModel : ObservableObject {
    @Published var selectedTopic: Topic?
}

 class ActionTopicData: ObservableObject {
     @Published var topics: [Topic] = [
        Topic(name: "Display Data", image: "chart.line.uptrend.xyaxis"),
        Topic(name: "Refill Control", image: "sink"),
        Topic(name: "Balling Control", image: "syringe"),
        Topic(name: "Feed Control", image: "popcorn"),
        Topic(name: "Heating", image: "thermometer.medium"),
        Topic(name: "Schedule", image: "timer")
    ]
}

class SetupTopicData: ObservableObject {
    @Published var topics: [Topic] = [
        Topic(name: "Select Controller", image: "gamecontroller"),
        Topic(name: "Info", image: "info.bubble"),
    ]
}

struct TopicMenu: View {
    @Binding var actionTopics: [Topic]
    @Binding var setupTopics: [Topic]
    @EnvironmentObject var topicNavigationModel: TopicNavigationModel
    @EnvironmentObject var serverProfileSelectionNavigationModel: ServerProfileSelectionNavigationModel
        
    var body: some View {
        let flgDisableMenuEntries = (serverProfileSelectionNavigationModel.serverProfileSelection == nil)
        List(selection: $topicNavigationModel.selectedTopic) {
            Section("Actions") {
                ForEach(actionTopics) { topic in
                    HStack {
                        Image(systemName: topic.image).disabled(flgDisableMenuEntries).foregroundColor(flgDisableMenuEntries ? .gray : .black)
                        Button("\(topic.name) \( topicNavigationModel.selectedTopic?.id == topic.id ? "selected" : "" )") {
                            topicNavigationModel.selectedTopic = topic
                        }
                        .disabled(flgDisableMenuEntries)
                        .foregroundColor(flgDisableMenuEntries ? .gray : .black)
                    }
                }
            }
            Section("Setup") {
                ForEach(setupTopics) { topic in
                    HStack {
                        Image(systemName: topic.image)
                        Button("\(topic.name) \( topicNavigationModel.selectedTopic?.id == topic.id ? "selected" : "" )") {
                            topicNavigationModel.selectedTopic = topic
                        }
                    }
                }
            }
        }
        .navigationTitle("Aquarium Controller")
    }
}

struct TopicMenuContainer: View {
    @StateObject var actionTopicDataPreview = ActionTopicData()
    @StateObject var setupTopicDataPreview = SetupTopicData()
    @StateObject var topicNavigationModelPreview = TopicNavigationModel()
    @StateObject var controllerSelectionNavigationModelPreview = ServerProfileSelectionNavigationModel()

    var body: some View {
        TopicMenu(actionTopics: $actionTopicDataPreview.topics,
                  setupTopics: $setupTopicDataPreview.topics)
                    .environmentObject(topicNavigationModelPreview)
                    .environmentObject(controllerSelectionNavigationModelPreview)
    }
}

struct TopicMenu_Previews: PreviewProvider {
    static var previews: some View {
        TopicMenuContainer()
    }
}
