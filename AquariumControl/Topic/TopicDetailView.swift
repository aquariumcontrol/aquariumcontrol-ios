//
//  TopicDetail.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.07.23.
//

import SwiftUI

struct TopicDetailView: View {
    let topic: Topic
    @EnvironmentObject var topicNavigationModel : TopicNavigationModel

    var body : some View {
        Text(topic.name)
    }
}

#if arch(arm64) && canImport(PreviewSnapshots)
import PreviewSnapshots

struct TopicDetail_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<Topic> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TopicDetailView - standard", state: Topic(name : "Preview", image: ""))
            ],
            configure: { state in
                TopicDetailView(topic: state)
            }
        )
    }
}
#endif
