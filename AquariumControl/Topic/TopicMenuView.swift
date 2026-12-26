//
//  TopicMenuView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.06.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import SwiftUI

// [impl->SW_REQ__ios__app_navigation_shell]
struct TopicMenuView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    var actionTopicData: ActionTopicData
    var setupTopicData: SetupTopicData
    @Environment(TopicNavigationModel.self) var topicNavigationModel
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    
    var body: some View {
        @Bindable
        var topicNavigationModel = topicNavigationModel
        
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

@MainActor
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
                .environment(state.topicNavigationModelPreview)
                .environment(state.serverProfileMockData)
            }
        )
    }
    @MainActor
    struct TopicMenuPreviewState {
        var actionTopicDataPreview = ActionTopicData()
        var setupTopicDataPreview = SetupTopicData()
        var topicNavigationModelPreview = TopicNavigationModel()
        var serverProfileMockData = ServerProfileMockData()
    }
}
#endif
