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
import SharedAquariumControl

struct HeatingStatsViewWrapper: View, Equatable {
    static func == (lhs: HeatingStatsViewWrapper, rhs: HeatingStatsViewWrapper) -> Bool {
        // If it is the same object instance, do not re-render
        if lhs.statsData === rhs.statsData { return true }
        
        // Otherwise, check for data changes
        return lhs.statsData.ambientTemperatureDailyStatsDataSeries.count == rhs.statsData.ambientTemperatureDailyStatsDataSeries.count &&
               lhs.statsData.ambientTemperatureDailyStatsDataSeries.last?.dailyStatsValue == rhs.statsData.ambientTemperatureDailyStatsDataSeries.last?.dailyStatsValue
    }
    
    var statsData: HeatingStatsData
    
    var body: some View {
        HeatingStatsView(heatingStatsData: statsData)
    }
}

struct HeatingView<ViewModelHeatingControl, ViewModelHeatingDailyStats, ViewModelServerProfileData>: View
    where ViewModelHeatingControl: HeatingControlDataProvider,
          ViewModelHeatingDailyStats: HeatingDailyStatsDataProvider,
          ViewModelServerProfileData: ServerProfileDataProvider
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var heatingGetControlData: ViewModelHeatingControl
    var heatingGetDailyStatsData: ViewModelHeatingDailyStats
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                HeatingControlView<ViewModelHeatingControl, ViewModelServerProfileData>(heatingGetControlData: heatingGetControlData)
                
                ZStack {
                    HeatingStatsViewWrapper(statsData: heatingGetDailyStatsData.heatingStatsData)
                        .opacity(heatingGetDailyStatsData.isLoading ? 0.4 : 1.0)
                    
                    if heatingGetDailyStatsData.isLoading {
                        ProgressView("Loading statistics...")
                            .padding()
                            .background(Capsule().fill(.ultraThinMaterial))
                    }
                }
            }
            .padding()
        }
        .onAppear {
            Task { await heatingGetControlData.loadData() }
            Task { await heatingGetDailyStatsData.loadData() }
        }
        .refreshable {
            await withTaskGroup(of: Void.self) { group in
                group.addTask { await heatingGetControlData.loadData() }
                group.addTask { await heatingGetDailyStatsData.loadData() }
            }
        }
        .navigationTitle("Heating")
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct Heating_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    @MainActor static var snapshots: PreviewSnapshots<HeatingPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "HeatingView - standard", state: HeatingPreviewState()),
            ],
            configure: { state in
                HeatingView<HeatingControlMockData, HeatingDailyStatsMockData, ServerProfileMockData>(
                    heatingGetControlData: state.heatingGetControlData,
                    heatingGetDailyStatsData: state.heatingGetDailyStatsData
                )
                .environment(ServerProfileMockData())
            }
        )
    }
    
        @MainActor
    struct HeatingPreviewState {
        var heatingGetControlData = HeatingControlMockData()
        var heatingGetDailyStatsData = HeatingDailyStatsMockData()
    }
}
#endif
