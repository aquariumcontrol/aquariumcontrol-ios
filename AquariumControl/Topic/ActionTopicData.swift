//
//  ActionTopicData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import Foundation

class ActionTopicData: ObservableObject {
    @Published var topics: [Topic] = [
        Topic(name: Constants.ActionTopicDisplayData, image: "chart.line.uptrend.xyaxis"),
        Topic(name: Constants.ActionTopicRefillControl, image: "sink"),
        Topic(name: Constants.ActionTopicBallingControl, image: "syringe"),
        Topic(name: Constants.ActionTopicFeedControl, image: "popcorn"),
        Topic(name: Constants.ActionTopicHeating, image: "thermometer.medium"),
        Topic(name: Constants.ActionTopicSchedule, image: "timer")
   ]
}
