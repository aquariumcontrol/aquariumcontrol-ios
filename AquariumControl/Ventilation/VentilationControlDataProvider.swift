//
//  VentilationControlDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import Foundation

protocol VentilationControlDataProvider: ObservableObject {
    @MainActor var ventilationSwitchOnTemp: Double { get set }
    @MainActor var ventilationSwitchOffTemp: Double { get set }
    @MainActor var ventilationControlData: [VentilationControlData] { get }
}
