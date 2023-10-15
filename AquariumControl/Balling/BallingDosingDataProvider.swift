//
//  BallingDosingDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

protocol BallingDosingDataProvider: ObservableObject {
    nonisolated var ballingDosingData: [BallingSetVal] { get set }
}
