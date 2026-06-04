//
//  FeedScheduleGetEntries.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import Foundation
import SharedAquariumControl
import Observation

@MainActor
@Observable
class FeedScheduleGetEntries: FeedScheduleEntriesProvider {
    var feedScheduleEntries: [FeedScheduleEntryContainer] = []
    
    private let repository: FeedScheduleRepository
    
    init(repository: FeedScheduleRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.feedScheduleRepository
        
        Task {
            do {
                try await self.repository.scheduleFlow.collect(
                    collector: FlowCollector<DataFetchResult<NSArray>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("FeedScheduleGetEntries: Error: \(error)")
        }
    }
    
    func addEntry(profileId: Int, profileName: String, date: Date, isDaily: Bool) async throws {
        try await repository.addFeedScheduleEntry(
            feedProfileId: Int32(profileId),
            feedProfileName: profileName,
            repeatDaily: isDaily,
            timestampMillis: Int64(date.timeIntervalSince1970 * 1000)
        )
    }
    
    func removeEntry(entry: FeedScheduleEntryContainer) async throws {
        try await repository.deleteFeedScheduleEntry(feedScheduleEntry: entry.feedScheduleEntry)
    }

    private func handleResult(_ result: DataFetchResult<NSArray>) {
        if let success = result as? DataFetchResultSuccess<NSArray> {
            if let items = success.data as? [FeedScheduleEntry] {
                self.feedScheduleEntries = items.map { FeedScheduleEntryContainer(feedScheduleEntry: $0) }
            }
        }
    }
}

#if DEBUG
@MainActor
@Observable
class FeedScheduleEntriesMockData: FeedScheduleEntriesProvider {
    var feedScheduleEntries: [FeedScheduleEntryContainer] = []
    
            init() {
        // Timezone-independent definition using the project's default UTC formatter
        let baseDate = DateFormatter.defaultDisplayFormatter.date(from: "2024-01-01 12:00:00") ?? Date()
        
        self.feedScheduleEntries = [
            FeedScheduleEntryContainer(timestamp: baseDate, profileName: "Standard", profileId: 1, isDaily: true, isWeekly: false),
            FeedScheduleEntryContainer(timestamp: baseDate.addingTimeInterval(3600), profileName: "Heavy", profileId: 2, isDaily: false, isWeekly: false)
        ]
    }
    
    func loadData() async {}
    func addEntry(profileId: Int, profileName: String, date: Date, isDaily: Bool) async throws {}
    func removeEntry(entry: FeedScheduleEntryContainer) async throws {}
}
#endif
