//
//  BallingHistoryDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

protocol BallingHistoryDataProvider: ObservableObject {
    nonisolated var ballingHistoryData: [BallingEvent] { get set }
}
