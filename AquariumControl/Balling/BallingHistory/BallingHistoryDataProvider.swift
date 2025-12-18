//
//  BallingHistoryDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

@MainActor
protocol BallingHistoryDataProvider: ObservableObject {
    var ballingHistoryData: [BallingEvent] { get set }
    func loadData() async
}
