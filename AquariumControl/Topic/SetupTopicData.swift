//
//  SetupTopicData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import Foundation

class SetupTopicData: ObservableObject {
    @Published var topics: [Topic] = [
        Topic(name: "Select Controller", image: "gamecontroller"),
        Topic(name: "Info", image: "info.bubble"),
    ]
}

