//
//  ContentView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.06.23.
//

import SwiftUI

struct Topic : Identifiable, Hashable {
    let name: String
    let id = UUID()
    let disabled: Bool
}

class TopicNavigationModel : ObservableObject {
    @Published var selectedTopicId: Topic?
}

class ActionTopicData: ObservableObject {
    @Published var topics: [Topic] = [
        Topic(name: "Overview", disabled: true),
        Topic(name: "Display Data", disabled: true),
        Topic(name: "Refill Control", disabled: true),
        Topic(name: "Balling Control", disabled: true),
        Topic(name: "Feed Control", disabled: true),
        Topic(name: "Heating", disabled: true),
    ]
}

class SetupTopicData: ObservableObject {
    @Published var topics: [Topic] = [
        Topic(name: "Select Controller", disabled: false),
        Topic(name: "Info", disabled: false),
    ]
}

struct TopicDetail: View {
    let topic: Topic
    @EnvironmentObject var topicNavigationModel : TopicNavigationModel

    var body : some View {
        Text("Topic: \(topic.name)")
    }
}

struct SomeOtherView: View {
    var body: some View {
        Text("Some other view")
    }
}

struct TopicMenu: View {
    @Binding var actionTopics : [Topic]
    @Binding var setupTopics : [Topic]
    @EnvironmentObject var topicNavigationModel: TopicNavigationModel
       
    var body: some View {
        NavigationSplitView {
            List(selection: $topicNavigationModel.selectedTopicId) {
                Section("Actions") {
                    ForEach(actionTopics) { topic in
                        Button("\(topic.name) \( topicNavigationModel.selectedTopicId?.id == topic.id ? "selected" : "" )") {
                            topicNavigationModel.selectedTopicId = topic
                        }
                        .disabled(topic.disabled)
                        .foregroundColor(topic.disabled ? .gray : .black)
                    }
                }
                Section("Setup") {
                    ForEach(setupTopics) { topic in
                        Button("\(topic.name) \( topicNavigationModel.selectedTopicId?.id == topic.id ? "selected" : "" )") {
                            topicNavigationModel.selectedTopicId = topic
                        }
                        .disabled(topic.disabled)
                        .foregroundColor(topic.disabled ? .gray : .black)
                    }
                }
            }
            .navigationTitle("Aquarium Controller")
        }
        detail: {
            VStack {
                TopicDetail(topic: topicNavigationModel.selectedTopicId ?? Topic(name: "Select", disabled: false))
            }
            .padding()
        }
    }
}

/*
 struct ContentView_Previews: PreviewProvider {
 @State var topicNavigationModelPreview = TopicNavigationModel()
 @State var topicDataPreview = TopicData()
 
 static var previews: some View {
 TopicMenu(topics: topicDataPreview.topics).environmentObject(topicNavigationModelPreview)
 }
 }
 */
