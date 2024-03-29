//
//  HeatingControlDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import Foundation

protocol HeatingControlDataProvider: ObservableObject {
    @MainActor var heatingSwitchOnTemp: Double { get set }
    @MainActor var heatingSwitchOffTemp: Double { get set }
    @MainActor var heatingControlData: [HeatingControlData] { get }
}
