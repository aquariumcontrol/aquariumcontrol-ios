//
//  TimeDataSeriesView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import SwiftUI
import Charts

/// The `TimeDataSeriesView` struct.
// [impl->SW_REQ__ios__ui_timedata_charts]
struct TimeDataSeriesView<ViewModelTimeDataSeriesProvider, ViewModelServerProfileData>: View
where ViewModelTimeDataSeriesProvider: TimeDataSeriesDataProvider,
      ViewModelServerProfileData: ServerProfileDataProvider
{
    /// The `displayGetData` property.
    var displayGetData: ViewModelTimeDataSeriesProvider
    @Environment(ViewModelServerProfileData.self) var serverProfileData

    /// The `body` property.
    var body: some View {
        NavigationStack {
            VStack {
                ScrollView(.vertical) {
                    Text("Selected profile: \(serverProfileData.serverProfileSelection?.name ?? "None")")
                        .font(.subheadline)
                        .padding(.top)
                    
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
            .navigationTitle("Time data")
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
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
/// The `TimeDataSeries_Previews` struct.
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
                TimeDataSeriesView<TimeDataSeriesMockData, ServerProfileMockData>(displayGetData: state).environment(ServerProfileMockData())
            }
        )
    }
}
#endif
