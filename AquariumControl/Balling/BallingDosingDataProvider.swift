//
//  BallingDosingDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

protocol BallingDosingDataProvider: ObservableObject {
    @MainActor var ballingDosingData: [BallingSetVal] { get set }
    func loadData() async
}
