//
//  SetupTopicData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import Foundation

class SetupTopicData: ObservableObject {
    @Published var topics: [Topic] = [
        Topic(name: SetupTopic.SelectController.rawValue, image: "gamecontroller"),
        Topic(name: SetupTopic.Info.rawValue, image: "info.bubble"),
    ]
}

