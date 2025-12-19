//
//  VentilationControlMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//
//  Mock data for preview/test cases

import Foundation

@MainActor
class VentilationControlMockData: ObservableObject, VentilationControlDataProvider {   
    // Conformance to VentilationControlDataProvider
    @Published var ventilationSwitchOnTemperature: Double = 28.0
    @Published var ventilationSwitchOffTemperature: Double = 27.5
    @Published var ventilationControlData: [VentilationControlData] = []
    
    init() {
        // Initialize with default mock content for Previews
        let initialData = VentilationControlData(
            ventilationSwitchOnTemperature: ventilationSwitchOnTemperature,
            ventilationSwitchOffTemperature: ventilationSwitchOffTemperature
        )
        self.ventilationControlData = [initialData]
    }
    
    /// Simulates the async loading of data from the API
    func loadData() async {
        // In a mock, we can simply ensure the data array is populated
        if ventilationControlData.isEmpty {
            let mockEntry = VentilationControlData(
                ventilationSwitchOnTemperature: ventilationSwitchOnTemperature,
                ventilationSwitchOffTemperature: ventilationSwitchOffTemperature
            )
            self.ventilationControlData = [mockEntry]
        }
        
        // Mocking a slight delay to simulate network activity
        try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
    }
}
