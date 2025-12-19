//
//  FeedProfileApiParameter.swift
//  AquariumControl
//
//  Created by Uwe Martin on 19.12.25.
//

enum FeedApiParameter: String {
    case pause = "pause"
    case feed = "feed"
    case skimmer = "Skimmer"
    case mainPump1 = "MainPump1"
    case mainPump2 = "MainPump2"
    case auxPump1 = "AuxPump1"
    case auxPump2 = "AuxPump2"
    case duration = "Duration"
    case profileId = "profileId"
    case profileName = "profileName"
    case isWeekly = "isWeekly"
    case isDaily = "isDaily"
    case timestamp = "timestamp"
}
