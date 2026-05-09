//
//  BallingGetEventData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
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
import Observation

struct BallingLogStartResponse: Codable {
    let timestamp: String
}

@Observable
@MainActor
class BallingGetEventData: BallingHistoryDataProvider {
    var ballingHistoryData: [BallingEvent] = []
    var historyStartDate: Date?
    var isFetching: Bool = false
      
    private let serverProfile: ServerProfile?
    private var lastLoadedDate: Date?
    private let initialDate: Date
    
    init(serverProfile: ServerProfile?, initialDate: Date) {
        self.serverProfile = serverProfile
        self.initialDate = initialDate
        self.lastLoadedDate = initialDate
    }
    
    func loadStartDate() async {
        guard let serverProfile = serverProfile else { return }
        do {
            let response = try await GetData().decodedAsync(
                BallingLogStartResponse.self,
                serverProfile: serverProfile,
                action: "load_balling_log_start"
            )
            self.historyStartDate = DateFormatter.defaultDisplayFormatter.date(from: response.timestamp)
        } catch {
            print("BallingGetEventData: Error loading start date: \(error)")
        }
    }
    
    func loadData() async {
        ballingHistoryData = []
        lastLoadedDate = initialDate
        await loadStartDate()
        await loadMoreData()
    }
    
    func loadMoreData() async {
        guard let serverProfile = serverProfile, !isFetching else { return }
        
        isFetching = true
        defer { isFetching = false }
        
        var foundData = false
        var daysSearched = 0
        let maxDaysToSearch = 180 // Search up to ~6 months at a time if gaps are huge
        
        while !foundData && daysSearched < maxDaysToSearch {
            guard let dateToLoad = lastLoadedDate else { break }
            
            // 1. Check if we already reached or passed the start date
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
                    [BallingEvent].self,
                    serverProfile: serverProfile,
                    action: "load_balling_log",
                    parameters: ["date": dateString]
                )
                
                if !fetchedData.isEmpty {
                    self.ballingHistoryData.append(contentsOf: fetchedData)
                    self.ballingHistoryData.sort { $0.timestamp > $1.timestamp }
                    foundData = true
                }
            } catch {
                print("BallingGetEventData: Error loading data for \(dateString): \(error)")
                break // Stop on error
            }
            
            // Move to previous day
            lastLoadedDate = Calendar.current.date(byAdding: .day, value: -1, to: dateToLoad)
            daysSearched += 1
        }
    }
}
