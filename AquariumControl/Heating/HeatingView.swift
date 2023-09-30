//
//  HeatingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import SwiftUI

struct HeatingView: View {
    @ObservedObject var heatingGetControlData: HeatingGetControlData
    @ObservedObject var heatingGetDailyStatsData: HeatingGetDailyStatsData
    
    var body: some View {
        ScrollView {
            VStack {
                HeatingControlView<HeatingGetControlData>(heatingGetControlData: heatingGetControlData)
                HeatingDailyStatsView(heatingStatsData: heatingGetDailyStatsData.heatingStatsData)
            }
            .padding()
        }
    }
}

struct HeatingView_Previews: PreviewProvider {
    static var previews: some View {
        HeatingView(heatingGetControlData: HeatingGetControlData(serverProfile: ServerProfile()), heatingGetDailyStatsData: HeatingGetDailyStatsData(serverProfile: ServerProfile()))
    }
}
