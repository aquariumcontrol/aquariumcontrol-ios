//
//  VentilationControlDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import Foundation

@MainActor
protocol VentilationControlDataProvider: ObservableObject {
    var ventilationSwitchOnTemperature: Double { get set }
    var ventilationSwitchOffTemperature: Double { get set }
    var ventilationControlData: [VentilationControlData] { get }
    
    func loadData() async
}
