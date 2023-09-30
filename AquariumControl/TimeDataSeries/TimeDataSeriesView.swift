//
//  DisplayData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesView: View {
    @ObservedObject var displayGetData: TimeDataSeriesGetData
    @EnvironmentObject var serverProfileData: ServerProfileData

    var body: some View {
        Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
        
        ScrollView(.vertical) {
            TimeDataSeriesTemperatureChartView(displayData: displayGetData.displayData)
            TimeDataSeriesActuatorChartView(displayData: displayGetData.displayData)
            TimeDataSeriespHChartView(displayData: displayGetData.displayData)
            TimeDataSeriesConductivityChartView(displayData: displayGetData.displayData)
            TimeDataSeriesHumidityChartView(displayData: displayGetData.displayData)
            TimeDataSeriesMainTankLevelChartView(displayData: displayGetData.displayData)
        }
    }
}

struct TimeDataSeriesView_Previews: PreviewProvider {
    static var previews: some View {
        TimeDataSeriesView(displayGetData: TimeDataSeriesGetData(serverProfile: ServerProfile())).environmentObject(ServerProfileData())
    }
}
