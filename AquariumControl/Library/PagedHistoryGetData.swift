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

/// A response containing the timestamp of the start of the logs.
struct LogStartResponse: Codable {
    /// The timestamp of the start of the logs.
    let timestamp: String
}

/// A class for fetching paged history data.
@Observable
@MainActor
class PagedHistoryGetData<Event: HistoryEvent & Codable>: HistoryDataProvider {
    /// The loaded history data.
    var historyData: [Event] = []
    /// The date when the history starts.
    var historyStartDate: Date?
    /// A Boolean value indicating whether a fetch operation is in progress.
    var isFetching: Bool = false
    
    /// The server profile to use for requests.
    private let serverProfile: SharedAquariumControl.ControllerProfile?
    /// The date of the last loaded day.
    private var lastLoadedDate: Date?
    /// The initial date to start loading from.
    private let initialDate: Date
    /// The API action to use for fetching history data.
    private let action: String
    /// The API action to use for fetching the history start date.
    private let startAction: String
    
    /// Initializes a new paged history data provider.
    /// - Parameters:
    ///   - serverProfile: The server profile to use for requests.
    ///   - initialDate: The initial date to start loading from.
    ///   - action: The API action to use for fetching history data.
    ///   - startAction: The API action to use for fetching the history start date.
    init(serverProfile: SharedAquariumControl.ControllerProfile?, initialDate: Date, action: String, startAction: String) {
        self.serverProfile = serverProfile
        self.initialDate = initialDate
        self.lastLoadedDate = initialDate
        self.action = action
        self.startAction = startAction
    }
    
    /// Loads the start date of the history from the server.
    func loadStartDate() async {
        guard let serverProfile = serverProfile else { return }
        do {
            let response = try await GetData().decodedAsync(
                LogStartResponse.self,
                serverProfile: serverProfile,
                action: startAction
            )
            self.historyStartDate = DateFormatter.defaultDisplayFormatter.date(from: response.timestamp)
        } catch {
            print("PagedHistoryGetData: Error loading start date for \(startAction): \(error)")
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
        guard let serverProfile = serverProfile, !isFetching else { return }
        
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

            let dateString = DateFormatter.apiDateFormatter.string(from: dateToLoad)
            
            do {
                let fetchedData = try await GetData().decodedAsync(
                    [Event].self,
                    serverProfile: serverProfile,
                    action: action,
                    parameters: ["date": dateString]
                )
                
                if !fetchedData.isEmpty {
                    self.historyData.append(contentsOf: fetchedData)
                    self.historyData.sort { $0.timestamp > $1.timestamp }
                    foundData = true
                }
            } catch {
                print("PagedHistoryGetData: Error loading data for \(dateString) (\(action)): \(error)")
                break
            }
            
            lastLoadedDate = Calendar.current.date(byAdding: .day, value: -1, to: dateToLoad)
            daysSearched += 1
        }
    }
}
