//
//  ActionTopicData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import Foundation

class ActionTopicData: ObservableObject {
    @Published var topics: [Topic] = [
       Topic(name: "Display Data", image: "chart.line.uptrend.xyaxis"),
       Topic(name: "Refill Control", image: "sink"),
       Topic(name: "Balling Control", image: "syringe"),
       Topic(name: "Feed Control", image: "popcorn"),
       Topic(name: "Heating", image: "thermometer.medium"),
       Topic(name: "Schedule", image: "timer")
   ]
}
