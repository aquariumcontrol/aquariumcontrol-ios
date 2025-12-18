//
//  FeedHistoryDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.10.23.
//

import Foundation

@MainActor
protocol FeedHistoryDataProvider: ObservableObject {
    var feedHistoryData: [FeedEvent] { get set }
    func loadData() async
}
