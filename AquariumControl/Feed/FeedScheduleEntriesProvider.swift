//
//  FeedScheduleEntriesProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

@MainActor
protocol FeedScheduleEntriesProvider: ObservableObject {

    var feedScheduleEntries: [FeedScheduleEntry] { get set }
    
    func loadData() async
}
