//
//  HistoryEvent.swift
//  AquariumControl
//

import Foundation

/// A protocol representing a history event.
protocol HistoryEvent: Identifiable, Equatable {
    /// Unique identifier for the event.
    var id: String { get }
    /// The date and time when the event occurred.
    var timestamp: Date { get }
}
