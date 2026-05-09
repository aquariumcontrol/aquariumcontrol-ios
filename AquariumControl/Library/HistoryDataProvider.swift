//
//  HistoryDataProvider.swift
//  AquariumControl
//

import Foundation
import Observation

@MainActor
protocol HistoryDataProvider: AnyObject, Observable {
    associatedtype Event: HistoryEvent
    
    var historyData: [Event] { get set }
    var historyStartDate: Date? { get set }
    var isFetching: Bool { get set }
    
    func loadData() async
    func loadStartDate() async
    func loadMoreData() async
}
