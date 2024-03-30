//
//  HeatingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import PreviewSnapshots
import SwiftUI

struct HeatingView<ViewModelHeatingControl, ViewModelHeatingDailyStats>: View where ViewModelHeatingControl: HeatingControlDataProvider, ViewModelHeatingDailyStats: HeatingDailyStatsDataProvider  {
    @ObservedObject var heatingGetControlData: ViewModelHeatingControl
    @ObservedObject var heatingGetDailyStatsData: ViewModelHeatingDailyStats
    
    var body: some View {
        ScrollView {
            VStack {
                HeatingControlView(heatingGetControlData: heatingGetControlData)
                HeatingStatsView(heatingStatsData: heatingGetDailyStatsData.heatingStatsData)
            }
            .padding()
        }
    }
}

#if arch(arm64) && DEBUG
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
