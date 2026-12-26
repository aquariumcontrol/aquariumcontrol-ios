//
//  PagedHistoryGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.05.2026
//

/*
 * Copyright 2026 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in this Software without restriction, including without limitation the rights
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

/// A class for fetching date-paged history data via the shared KMP repositories.
// [impl->SW_REQ__ios__kmp_di_and_flow_bridge]
@Observable
@MainActor
class PagedHistoryGetData<Event: HistoryEvent>: HistoryDataProvider {
    /// The loaded history data.
    var historyData: [Event] = []
    /// The date when the history starts.
    var historyStartDate: Date?
    /// A Boolean value indicating whether a fetch operation is in progress.
    var isFetching: Bool = false

    /// The date of the last loaded day.
    private var lastLoadedDate: Date?
    /// The initial date to start loading from.
    private let initialDate: Date
    /// Closure fetching the earliest recorded history date via KMP.
    private let fetchStartDate: () async throws -> Date?
    /// Closure fetching history events for a calendar date (epoch ms) via KMP.
    private let fetchEventsForDate: (Int64) async throws -> [Event]

    /// Initializes a new paged history data provider backed by a KMP `HistoryRepository`.
    /// - Parameters:
    ///   - initialDate: The initial date to start loading from.
    ///   - fetchStartDate: Async closure returning the earliest history timestamp as a `Date`.
    ///   - fetchEventsForDate: Async closure returning history events for the given epoch-ms date.
    init(
        initialDate: Date,
        fetchStartDate: @escaping () async throws -> Date?,
        fetchEventsForDate: @escaping (Int64) async throws -> [Event]
    ) {
        self.initialDate = initialDate
        self.lastLoadedDate = initialDate
        self.fetchStartDate = fetchStartDate
        self.fetchEventsForDate = fetchEventsForDate
    }

    /// Loads the start date of the history via the shared KMP repository.
    func loadStartDate() async {
        do {
            self.historyStartDate = try await fetchStartDate()
        } catch {
            print("PagedHistoryGetData: Error loading start date: \(error)")
        }
    }

    /// Loads the initial set of data.
    func loadData() async {
        historyData = []
        lastLoadedDate = initialDate
        await loadStartDate()
        await loadMoreData()
    }

    /// Loads more data from previous days.
    func loadMoreData() async {
        guard !isFetching else { return }

        isFetching = true
        defer { isFetching = false }

        var foundData = false
        var daysSearched = 0
        let maxDaysToSearch = 180

        while !foundData && daysSearched < maxDaysToSearch {
            guard let dateToLoad = lastLoadedDate else { break }

            if let start = historyStartDate {
                let calendar = Calendar.current
                let dayToLoad = calendar.startOfDay(for: dateToLoad)
                let startDay = calendar.startOfDay(for: start)
                if dayToLoad < startDay {
                    break
                }
            }

            let dateMs = Int64(dateToLoad.timeIntervalSince1970 * 1000.0)

            do {
                let fetchedData = try await fetchEventsForDate(dateMs)

                if !fetchedData.isEmpty {
                    self.historyData.append(contentsOf: fetchedData)
                    self.historyData.sort { $0.timestamp > $1.timestamp }
                    foundData = true
                }
            } catch {
                print("PagedHistoryGetData: Error loading data for \(dateToLoad): \(error)")
                break
            }

            lastLoadedDate = Calendar.current.date(byAdding: .day, value: -1, to: dateToLoad)
            daysSearched += 1
        }
    }
}
