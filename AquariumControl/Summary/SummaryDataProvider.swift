//
//  SummaryDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

protocol SummaryDataProvider: ObservableObject {
    @MainActor var tableData: SummaryData { get set }
}
