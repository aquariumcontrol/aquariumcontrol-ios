//
//  DisplayData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import PreviewSnapshots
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

struct TimeDataSeries_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<TimeDataSeriesMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TimeDataSeriesView - standard", state: TimeDataSeriesMockData())
            ],
            configure: { state in
                TimeDataSeriesView(displayGetData: state).environmentObject(ServerProfileData())
            }
        )
    }
}
