//
//  RefillHistoryDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

@MainActor
protocol RefillHistoryDataProvider: ObservableObject {
    var refillHistoryData: [RefillEvent] { get set }
    func loadData() async
}
