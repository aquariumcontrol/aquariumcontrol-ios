//
//  HistoryDataProvider.swift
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
import Observation

/// A protocol that defines the requirements for a history data provider.
@MainActor
protocol HistoryDataProvider: AnyObject, Observable {
    /// The type of events provided by this data provider.
    associatedtype Event: HistoryEvent
    
    /// The collection of history events.
    var historyData: [Event] { get set }
    
    /// The start date of the history data, if available.
    var historyStartDate: Date? { get set }
    
    /// A Boolean value indicating whether data is currently being fetched.
    var isFetching: Bool { get set }
    
    /// Loads the initial set of history data.
    func loadData() async
    
    /// Loads the start date of the history data.
    func loadStartDate() async
    
    /// Loads more history data from the source.
    func loadMoreData() async
}
