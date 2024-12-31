//
//  ActionTopicData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import Foundation

class ActionTopicData: ObservableObject {
    @Published var topics: [Topic] = [
        Topic(name: ActionTopic.DisplayData.rawValue, image: "chart.line.uptrend.xyaxis"),
        Topic(name: ActionTopic.Refill.rawValue, image: "sink"),
        Topic(name: ActionTopic.Balling.rawValue, image: "syringe"),
        Topic(name: ActionTopic.Feed.rawValue, image: "popcorn"),
        Topic(name: ActionTopic.Heating.rawValue, image: "thermometer.medium"),
        Topic(name: ActionTopic.Ventilation.rawValue, image: "fanblades"),
        Topic(name: ActionTopic.Schedule.rawValue, image: "timer")
   ]
}
