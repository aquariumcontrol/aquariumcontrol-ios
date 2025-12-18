//
//  TimeDataSeriesDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 12.10.23.
//

import Foundation

@MainActor
protocol TimeDataSeriesDataProvider: ObservableObject {
    var displayData: TimeDataSeries { get set }
    func loadData() async
}
