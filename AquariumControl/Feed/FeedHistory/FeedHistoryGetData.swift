//
//  FeedHistoryGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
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

@Observable
@MainActor
class FeedHistoryGetData: FeedHistoryDataProvider {
    var feedHistoryData: [FeedEvent] = []
    
    private let serverProfile: ServerProfile?
    private let scope: HistoryScope
    
    init(serverProfile: ServerProfile?, scope: HistoryScope) {
        self.serverProfile = serverProfile
        self.scope = scope
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
        
        // Determine parameters based on scope
        let period = (scope == .Week) ? "7d" : "24h"
        
        do {
            // Fetch directly into [FeedEvent]
            let fetchedData = try await GetData().decodedAsync(
                [FeedEvent].self,
                serverProfile: serverProfile,
                action: "load_feed_log",
                parameters: ["period": period]
            )
            self.feedHistoryData = fetchedData
        } catch {
            print("FeedHistoryGetData: Error loading data: \(error)")
        }
    }
}
