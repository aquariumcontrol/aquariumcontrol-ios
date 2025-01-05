//
//  ContentView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.06.23.
//

import SwiftUI

struct TopicMenuView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @ObservedObject var actionTopicData: ActionTopicData
    @ObservedObject var setupTopicData: SetupTopicData
    @EnvironmentObject var topicNavigationModel: TopicNavigationModel
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    
    var body: some View {
        let flgDisableMenuEntries = !(serverProfileData.serverProfileSelection != nil)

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

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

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
                TopicMenuView<ServerProfileMockData>(
                    actionTopicData: state.actionTopicDataPreview,
                    setupTopicData: state.setupTopicDataPreview)
                .environmentObject(state.topicNavigationModelPreview)
                .environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    struct TopicMenuPreviewState {
        var actionTopicDataPreview = ActionTopicData()
        var setupTopicDataPreview = SetupTopicData()
        var topicNavigationModelPreview = TopicNavigationModel()
        var serverProfileMockData = ServerProfileMockData()
    }
}
#endif
