//
//  HeatingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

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

struct HeatingView_Previews: PreviewProvider {
    static var previews: some View {
        HeatingView(heatingGetControlData: HeatingControlMockData(), heatingGetDailyStatsData: HeatingDailyStatsMockData())
    }
}
