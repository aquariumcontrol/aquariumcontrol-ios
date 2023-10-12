//
//  DisplayData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesView<ViewModelTimeDataSeriesProvider>: View where ViewModelTimeDataSeriesProvider: TimeDataSeriesDataProvider {
    @ObservedObject var displayGetData: ViewModelTimeDataSeriesProvider
    @EnvironmentObject var serverProfileData: ServerProfileData

    var body: some View {
        VStack {
            Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "Preview")")
            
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
}

struct TimeDataSeriesView_Previews: PreviewProvider {
    static var previews: some View {
        let timeDataSeries = TimeDataSeriesMockData()
        TimeDataSeriesView(displayGetData: timeDataSeries).environmentObject(ServerProfileData())
    }
}
