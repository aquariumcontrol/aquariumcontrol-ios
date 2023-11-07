//
//  ContentView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.06.23.
//

import PreviewSnapshots
import SwiftUI

struct TopicMenuView: View {
    @Binding var actionTopics: [Topic]
    @Binding var setupTopics: [Topic]
    @EnvironmentObject var topicNavigationModel: TopicNavigationModel
    @EnvironmentObject var serverProfileData: ServerProfileData
    
    init(actionTopics: Binding<[Topic]>, setupTopics: Binding<[Topic]>) {
        self._actionTopics = actionTopics
        self._setupTopics = setupTopics
        //Use this if NavigationBarTitle is with Large Font
        // 08.10.2023 broke after XCode Update
        //UINavigationBar.appearance().largeTitleTextAttributes = [.font : UIFont(name: "Arial", size: 32)!]
    }
    var body: some View {
        let flgDisableMenuEntries = (serverProfileData.serverProfileSelection == nil)
        List(selection: $topicNavigationModel.selectedTopic) {
            Section("Actions") {
                ForEach(actionTopics) { topic in
                    HStack {
                        Image(systemName: topic.image).disabled(flgDisableMenuEntries)
                        Button("\(topic.name)") {
                            topicNavigationModel.selectedTopic = topic
                        }
                        .disabled(flgDisableMenuEntries)
                    }
                    .foregroundStyle(flgDisableMenuEntries ? .gray : .accentColor)
                }
            }
            Section("Setup") {
                ForEach(setupTopics) { topic in
                    HStack {
                        Image(systemName: topic.image)
                        Button("\(topic.name)") {
                            topicNavigationModel.selectedTopic = topic
                        }
                    }
                }
            }
        }
        .frame(alignment: .leading)
        .padding()
        .navigationTitle("Aquarium Controller")
    }
}

struct TopicMenu_Previews: PreviewProvider {

    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<TopicMenuPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TopicMenuView - standard", state: TopicMenuPreviewState()),
            ],
            configure: { state in
                TopicMenuView(
                    actionTopics: state.$actionTopics,
                    setupTopics: state.$setupTopics)
                .environmentObject(state.topicNavigationModelPreview)
                .environmentObject(state.serverProfileDataPreview)
            }
        )
    }
    
    struct TopicMenuPreviewState {
        var actionTopicDataPreview = ActionTopicData()
        var setupTopicDataPreview = SetupTopicData()
        var topicNavigationModelPreview = TopicNavigationModel()
        var serverProfileDataPreview = ServerProfileData()
        @State var actionTopics: [Topic]
        @State var setupTopics: [Topic]
        
        init() {
            actionTopics = actionTopicDataPreview.topics
            setupTopics = setupTopicDataPreview.topics
        }
    }
}

