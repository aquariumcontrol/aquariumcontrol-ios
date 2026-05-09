//
//  HistoryEvent.swift
//  AquariumControl
//

import Foundation

protocol HistoryEvent: Identifiable, Equatable {
    var id: UUID { get }
    var timestamp: Date { get }
}
