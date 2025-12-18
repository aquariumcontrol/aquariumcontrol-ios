//
//  HeatingControlDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import Foundation

@MainActor
protocol HeatingControlDataProvider: ObservableObject {
    var heatingSwitchOnTemp: Double { get set }
    var heatingSwitchOffTemp: Double { get set }
    var heatingControlData: [HeatingControlData] { get }
    
    func loadData() async
}
