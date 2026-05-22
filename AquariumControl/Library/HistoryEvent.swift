//
//  HistoryEvent.swift
//  AquariumControl
//

import Foundation

protocol HistoryEvent: Identifiable, Equatable {
    var id: String { get }
    var timestamp: Date { get }
}
