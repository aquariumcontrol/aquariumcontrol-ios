//
//  HeatingView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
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
import SharedAquariumControl

struct HeatingView<ViewModelHeatingControl, ViewModelHeatingDailyStats, ViewModelServerProfileData>: View
    where ViewModelHeatingControl: HeatingControlDataProvider,
          ViewModelHeatingDailyStats: HeatingDailyStatsDataProvider,
          ViewModelServerProfileData: ServerProfileDataProvider
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var heatingGetControlData: ViewModelHeatingControl
    var heatingGetDailyStatsData: ViewModelHeatingDailyStats
    
    var body: some View {
        
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    HeatingControlView<ViewModelHeatingControl, ViewModelServerProfileData>(heatingGetControlData: heatingGetControlData)
                    HeatingStatsView(heatingStatsData: heatingGetDailyStatsData.heatingStatsData)
                }
                .padding()
            }
            .onAppear {
                Task {
                    await loadAllData()
                }
            }
            .refreshable {
                await loadAllData()
            }
            .navigationTitle("Heating")
        }
    }
    
    private func loadAllData() async {
        await withTaskGroup(of: Void.self) { group in
            group.addTask { await heatingGetControlData.loadData() }
            group.addTask { await heatingGetDailyStatsData.loadData() }
        }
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
