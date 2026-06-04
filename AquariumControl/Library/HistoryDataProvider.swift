//
//  HistoryDataProvider.swift
//  AquariumControl
//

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
