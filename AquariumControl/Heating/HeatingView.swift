//
//  HeatingView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import SwiftUI

struct HeatingView<ViewModelHeatingControl, ViewModelHeatingDailyStats>: View
    where ViewModelHeatingControl: HeatingControlDataProvider,
          ViewModelHeatingDailyStats: HeatingDailyStatsDataProvider
{
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var heatingGetControlData: ViewModelHeatingControl
    @ObservedObject var heatingGetDailyStatsData: ViewModelHeatingDailyStats
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                HeatingControlView(heatingGetControlData: heatingGetControlData)
                HeatingStatsView(heatingStatsData: heatingGetDailyStatsData.heatingStatsData)
            }
            .padding()
        }
        .task {
            // Load data automatically when view appears
            await loadAllData()
        }
        .refreshable {
            // Native pull-to-refresh
            await loadAllData()
        }
    }
    
    private func loadAllData() async {
        await withTaskGroup(of: Void.self) { group in
            group.addTask { await heatingGetControlData.loadData() }
            // group.addTask { await heatingGetDailyStatsData.loadData() } // Uncomment if Stats provider is updated
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapShots)
import PreviewSnapshots

struct Heating_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<HeatingPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "HeatingView - standard", state: HeatingPreviewState()),
            ],
            configure: { state in
                HeatingView(
                    heatingGetControlData: state.heatingGetControlData,
                    heatingGetDailyStatsData: state.heatingGetDailyStatsData
                )
            }
        )
    }
    
    struct HeatingPreviewState {
        var heatingGetControlData = HeatingControlMockData()
        var heatingGetDailyStatsData = HeatingDailyStatsMockData()
    }
}
#endif
