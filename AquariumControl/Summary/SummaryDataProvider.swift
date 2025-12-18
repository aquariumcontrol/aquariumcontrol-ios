//
//  SummaryDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

@MainActor
protocol SummaryDataProvider: ObservableObject {
    var tableData: SummaryData { get set }
    func loadData() async
}
