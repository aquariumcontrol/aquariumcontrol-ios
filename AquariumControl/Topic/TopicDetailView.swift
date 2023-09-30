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

struct TopicDetail_Previews: PreviewProvider {
    static var previews: some View {
        TopicDetailView(topic: Topic(name : "Preview", image: ""))
    }
}

