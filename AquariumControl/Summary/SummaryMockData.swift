//
//  SummaryDataMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

class SummaryMockData: SummaryDataProvider {
    var tableData: SummaryData
    
    init() {
        tableData = SummaryData(timestamp: "2023-10-15", tempWater: "25.0", tempWaterFiltered: "25.1", pH: "7.0", pHFiltered: "7.1", conductivity: "50000", conductivityFiltered: "50001", tankLevelSwitch: "HIGH", ultraSonicDistance: "100", ultraSonicDistanceFiltered: "101", surfaceVentilation: "ON", refillTankLevel: "70", refillTankLevelFiltered: "71", tempAmbient: "23.0", humidityAmbient: "70.0%", heating: "ON")
    }
}
