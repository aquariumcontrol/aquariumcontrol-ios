//
//  SummaryMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

class SummaryMockData: SummaryDataProvider {
    @Published var tableData: SummaryData
    
    init() {
        tableData = SummaryData(
            timestamp: Date(),
            tempWater: 25.0,
            tempWaterFiltered: 25.1,
            pH: 7.0,
            pHFiltered: 7.1,
            conductivity: 50000,
            conductivityFiltered: 50001,
            tankLevelSwitch: "HIGH",
            surfaceVentilation: true,
            tempAmbient: 23.0,
            humidityAmbient: 70.0,
            heating: true
        )
    }
    
    func loadData() async {
        // Mock delay
        try? await Task.sleep(nanoseconds: 500_000_000)
    }
}
