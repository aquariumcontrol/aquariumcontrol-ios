//
//  ContentView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.06.23.
//

import PreviewSnapshots
import SwiftUI

struct TopicMenuView: View {
    @ObservedObject var actionTopicData: ActionTopicData
    @ObservedObject var setupTopicData: SetupTopicData
    @EnvironmentObject var topicNavigationModel: TopicNavigationModel
    @EnvironmentObject var serverProfileData: ServerProfileData
    
    var body: some View {
        let flgDisableMenuEntries = (serverProfileData.serverProfileSelection == nil)
        List(selection: $topicNavigationModel.selectedTopic) {
            Section("Actions") {
                ForEach(actionTopicData.topics) { topic in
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
                ForEach(setupTopicData.topics) { topic in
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
                    actionTopicData: state.actionTopicDataPreview,
                    setupTopicData: state.setupTopicDataPreview)
                .environmentObject(state.topicNavigationModelPreview)
                .environmentObject(state.serverProfileDataPreview)
            }
        )
    }
    
    struct TopicMenuPreviewState {
        @StateObject var actionTopicDataPreview = ActionTopicData()
        @StateObject var setupTopicDataPreview = SetupTopicData()
        var topicNavigationModelPreview = TopicNavigationModel()
        var serverProfileDataPreview = ServerProfileData()
    }
}

