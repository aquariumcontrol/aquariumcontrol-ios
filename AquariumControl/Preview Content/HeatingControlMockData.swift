//
//  HeatingControlMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//
//  Mock data for preview/test cases

import Foundation

@MainActor
class HeatingControlMockData: ObservableObject, HeatingControlDataProvider {
    // MARK: - Protocol Conformance
    @Published var heatingSwitchOnTemperature: Double = 24.0
    @Published var heatingSwitchOffTemperature: Double = 25.5
    @Published var heatingControlData: [HeatingControlData] = []
    
    init() {
        // Initialize with default mock content for Previews
        let initialData = HeatingControlData(
            heatingSwitchOnTemperature: heatingSwitchOnTemperature,
            heatingSwitchOffTemperature: heatingSwitchOffTemperature
        )
        self.heatingControlData = [initialData]
    }
    
    /// Simulates the async loading of data from the API
    func loadData() async {
        // Mocking a slight delay to simulate network activity
        try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        
        // Ensure data is populated if it was cleared
        if heatingControlData.isEmpty {
            let mockEntry = HeatingControlData(
                heatingSwitchOnTemperature: heatingSwitchOnTemperature,
                heatingSwitchOffTemperature: heatingSwitchOffTemperature
            )
            self.heatingControlData = [mockEntry]
        }
    }
}
