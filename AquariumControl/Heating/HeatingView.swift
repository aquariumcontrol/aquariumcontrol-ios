//
//  HeatingView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.2023
//

/*
 * Copyright 2025 Uwe Martin
 * 
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in this Software without restriction, including without limitation the rights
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

/// A wrapper view for the heating statistics that implements `Equatable` to prevent unnecessary re-renders.
struct HeatingStatsViewWrapper: View, Equatable {
    
    /// Compares two instances of `HeatingStatsViewWrapper` for equality.
    ///
    /// - Parameters:
    ///   - lhs: The left-hand side `HeatingStatsViewWrapper` to compare.
    ///   - rhs: The right-hand side `HeatingStatsViewWrapper` to compare.
    /// - Returns: `true` if the underlying statistics data is identical or unchangged; otherwise, `false`.
    static func == (lhs: HeatingStatsViewWrapper, rhs: HeatingStatsViewWrapper) -> Bool {
        // If it is the same object instance, do not re-render
        if lhs.statsData === rhs.statsData { return true }
        
        // Otherwise, check for data changes
        return lhs.statsData.ambientTemperatureDailyStatsDataSeries.count == rhs.statsData.ambientTemperatureDailyStatsDataSeries.count &&
               lhs.statsData.ambientTemperatureDailyStatsDataSeries.last?.dailyStatsValue == rhs.statsData.ambientTemperatureDailyStatsDataSeries.last?.dailyStatsValue
    }
    
    /// The heating statistics data to be displayed.
    var statsData: HeatingStatsData
    
    /// The body of the heating statistics view wrapper.
    var body: some View {
        HeatingStatsView(heatingStatsData: statsData)
    }
}

/// The main view for displaying and managing heating controls and statistics.
// [impl->SW_REQ__ios__ui_heating_manager]
struct HeatingView<ViewModelHeatingControl, ViewModelHeatingDailyStats, ViewModelServerProfileData>: View
    where ViewModelHeatingControl: HeatingControlDataProvider,
          ViewModelHeatingDailyStats: HeatingDailyStatsDataProvider,
          ViewModelServerProfileData: ServerProfileDataProvider
{
    /// The server profile data environment object.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    
    /// The data provider for heating control.
    var heatingGetControlData: ViewModelHeatingControl
    
    /// The data provider for heating daily statistics.
    var heatingGetDailyStatsData: ViewModelHeatingDailyStats
    
    /// The body of the heating view.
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

/// A preview provider for `HeatingView`.
@MainActor
struct Heating_Previews: PreviewProvider {
    
    /// The previews for `HeatingView`.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for the preview.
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
    
    /// The state for the heating view preview.
    @MainActor
    struct HeatingPreviewState {
        /// The mock data provider for heating control.
        var heatingGetControlData = HeatingControlMockData()
        
        /// The mock data provider for heating daily statistics.
        var heatingGetDailyStatsData = HeatingDailyStatsMockData()
    }
}
#endif
