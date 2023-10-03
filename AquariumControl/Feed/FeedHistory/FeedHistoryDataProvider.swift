//
//  FeedHistoryDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.10.23.
//

import Foundation

protocol FeedHistoryDataProvider: ObservableObject {
    nonisolated var feedHistoryData: [FeedEvent] { get set }
}
