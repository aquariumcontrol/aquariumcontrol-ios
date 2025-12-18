//
//  HeatingDailyStatsDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.23.
//

import Foundation

@MainActor
protocol HeatingDailyStatsDataProvider: ObservableObject {
    var heatingStatsData: HeatingStatsData { get set }
    func loadData() async
}
