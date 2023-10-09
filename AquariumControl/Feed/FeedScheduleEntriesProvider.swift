//
//  FeedScheduleEntriesProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

protocol FeedScheduleEntriesProvider: ObservableObject {

    nonisolated var feedScheduleEntries: [FeedScheduleEntry] { get set }
}
