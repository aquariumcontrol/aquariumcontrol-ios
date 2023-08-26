//
//  SetupTopicData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import Foundation

class SetupTopicData: ObservableObject {
    @Published var topics: [Topic] = [
        Topic(name: Constants.SetupTopicSelectController, image: "gamecontroller"),
        Topic(name: Constants.SetupTopicInfo, image: "info.bubble"),
    ]
}

