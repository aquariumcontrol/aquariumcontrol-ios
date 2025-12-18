//
//  TimeDataSeriesView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesView<ViewModelTimeDataSeriesProvider, ViewModelServerProfileData>: View
where ViewModelTimeDataSeriesProvider: TimeDataSeriesDataProvider,
      ViewModelServerProfileData: ServerProfileDataProvider
{
    @ObservedObject var displayGetData: ViewModelTimeDataSeriesProvider
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData

    var body: some View {
        VStack {
            Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
                .font(.subheadline)
                .padding(.top)
            
            ScrollView(.vertical) {
                // 1. Temperature Chart
                TimeDataSeriesTemperatureChartView(displayData: displayGetData.displayData)
                
                // 2. pH Chart
                TimeDataSeriespHChartView(displayData: displayGetData.displayData)
                
                // 3. Humidity Chart
                TimeDataSeriesHumidityChartView(displayData: displayGetData.displayData)
                
                // 4. Main Tank Level
                TimeDataSeriesMainTankLevelChartView(displayData: displayGetData.displayData)
                
                // 5. Actuators
                TimeDataSeriesActuatorChartView(displayData: displayGetData.displayData)
                
                // 6. Conductivity
                TimeDataSeriesConductivityChartView(displayData: displayGetData.displayData)
            }
        }
        .task {
            // Load data on appear
            await displayGetData.loadData()
        }
        .refreshable {
            // Pull to refresh
            await displayGetData.loadData()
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
