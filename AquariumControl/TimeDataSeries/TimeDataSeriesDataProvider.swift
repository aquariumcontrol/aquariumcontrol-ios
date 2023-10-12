//
//  TimeDataSeriesDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 12.10.23.
//

import Foundation

protocol TimeDataSeriesDataProvider: ObservableObject {
    nonisolated var displayData: TimeDataSeries { get set }
}
