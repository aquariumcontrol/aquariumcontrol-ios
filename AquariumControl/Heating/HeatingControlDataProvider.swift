//
//  HeatingControlDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import Foundation

@MainActor
protocol HeatingControlDataProvider: ObservableObject {
    var heatingSwitchOnTemperature: Double { get set }
    var heatingSwitchOffTemperature: Double { get set }
    var heatingControlData: [HeatingControlData] { get }
    
    func loadData() async
}
