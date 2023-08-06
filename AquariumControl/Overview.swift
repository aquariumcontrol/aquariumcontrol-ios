//
//  Overview.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.07.23.
//

import SwiftUI

struct Overview: View {
    @ObservedObject var overviewGetData : OverviewGetData
    
    var body: some View {
        Text("Timestamp: \(overviewGetData.tableData.timestamp)").font(.system(size: 12))
        Text("Temperature [°C]: Water=\(overviewGetData.tableData.tempWater) Ambient=\(overviewGetData.tableData.tempAmbient)").font(.system(size: 12))
        Text("pH: \(overviewGetData.tableData.pH) Conductivity [µS/cm]: \(overviewGetData.tableData.conductivity)").font(.system(size: 12))
        Text("Humidity [%]: \(overviewGetData.tableData.humidityAmbient) Tank level: \(overviewGetData.tableData.tankLevelSwitch)").font(.system(size: 12))
        Text("Surface ventilation: \(overviewGetData.tableData.surfaceVentilation) Heating: \(overviewGetData.tableData.heating)").font(.system(size: 12))
    }
}
