//
//  RefillHistoryDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

protocol RefillHistoryDataProvider: ObservableObject {
    nonisolated var refillHistoryData: [RefillEvent] { get }
}
