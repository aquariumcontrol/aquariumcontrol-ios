//
//  HeatingControlDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import Foundation

protocol HeatingControlDataProvider: ObservableObject {
    nonisolated var heatingSwitchOnTemp: Double { get set }
    nonisolated var heatingSwitchOffTemp: Double { get set }
    nonisolated var heatingControlData: [HeatingControlData] { get }
}
