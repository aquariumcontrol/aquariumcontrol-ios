//
//  DisplayData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesView<ViewModelTimeDataSeriesProvider, ViewModelServerProfileData>: View where ViewModelTimeDataSeriesProvider: TimeDataSeriesDataProvider, ViewModelServerProfileData: ServerProfileDataProvider {
    @ObservedObject var displayGetData: ViewModelTimeDataSeriesProvider
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData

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
        .refreshable {
            if let serverProfile = serverProfileData.serverProfileSelection {
                // Force a refresh of HeatingControlDataProvider, HeatingDailyStatsDataProvider
                serverProfileData.serverProfileSelection = nil
                serverProfileData.serverProfileSelection = serverProfile
            }
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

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
                TimeDataSeriesView<TimeDataSeriesMockData, ServerProfileMockData>(displayGetData: state).environmentObject(ServerProfileMockData())
            }
        )
    }
}
#endif
