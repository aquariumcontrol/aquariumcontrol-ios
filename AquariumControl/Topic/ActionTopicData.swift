//
//  ActionTopicData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import Foundation

enum ActionTopic: String {
    case DisplayData = "Display Data";
    case RefillControl = "Refill Control";
    case BallingControl = "Balling Control";
    case FeedControl = "Feed Control";
    case Heating = "Heating"
    case Schedule = "Schedule"
}

class ActionTopicData: ObservableObject {
    @Published var topics: [Topic] = [
        Topic(name: ActionTopic.DisplayData.rawValue, image: "chart.line.uptrend.xyaxis"),
        Topic(name: ActionTopic.RefillControl.rawValue, image: "sink"),
        Topic(name: ActionTopic.BallingControl.rawValue, image: "syringe"),
        Topic(name: ActionTopic.FeedControl.rawValue, image: "popcorn"),
        Topic(name: ActionTopic.Heating.rawValue, image: "thermometer.medium"),
        Topic(name: ActionTopic.Schedule.rawValue, image: "timer")
   ]
}
