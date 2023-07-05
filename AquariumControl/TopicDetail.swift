//
//  TopicDetail.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.07.23.
//

import SwiftUI

struct TopicDetail: View {
    let topic: Topic
    @EnvironmentObject var topicNavigationModel : TopicNavigationModel

    var body : some View {
        Text("Topic: \(topic.name)")
    }
}

struct TopicDetail_Previews: PreviewProvider {
    static var previews: some View {
        TopicDetail(topic: Topic(name : "Preview", image: ""))
    }
}

