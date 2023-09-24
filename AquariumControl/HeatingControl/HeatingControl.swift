//
//  HeatingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import SwiftUI

struct HeatingControl: View {
    @State private var showExecutionAlertNotification = Bool(false)
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var heatingGetControlData: HeatingGetControlData
    @ObservedObject var heatingGetDailyStatsData: HeatingGetDailyStatsData
    
    var body: some View {
        ScrollView {
            VStack {
                VStack {
                    Text("Heating Control")
                        .font(.headline)
                    if (heatingGetControlData.heatingControlData.isEmpty) {
                        Text("Error: Could not retrieve set values.")
                    }
                    else {
                        let heatingSwitchOffTempString = String(format: "%.1f", heatingGetControlData.heatingSwitchOffTemp)
                        let heatingSwitchOnTempString = String(format: "%.1f", heatingGetControlData.heatingSwitchOnTemp)
                        Text("Switch off temperature=\(heatingSwitchOffTempString)°C")
                        Text("Switch on temperature=\(heatingSwitchOnTempString)°C")
                        RangedValueSliderView(sliderLowVal: $heatingGetControlData.heatingSwitchOnTemp, sliderHighVal: $heatingGetControlData.heatingSwitchOffTemp, sliderMinVal: 20.0, sliderMaxVal: 30.0)
                            .frame(height: CGFloat(100.0))
                    }
                    Button("Update heating control parameter") {
                        _ = HeatingPostData(serverProfile: serverProfileData.serverProfileSelection, heatingSwitchOffTemp: heatingGetControlData.heatingSwitchOffTemp, heatingSwitchOnTemp: heatingGetControlData.heatingSwitchOnTemp)
                        showExecutionAlertNotification = true
                    }
                    .buttonStyle(.bordered)
                    .padding()
                    .alert("Updated heating control parameters", isPresented: $showExecutionAlertNotification) {
                        // giving feedback to user that something happened
                        Button("OK", role: .cancel) { }
                    }
                }
                .border(.primary)
                HeatingDailyStatsView(heatingStatsData: heatingGetDailyStatsData.heatingStatsData)
            }
            .padding()
        }
    }
}

struct HeatingControl_Previews: PreviewProvider {
    static var previews: some View {
        HeatingControl(heatingGetControlData: HeatingGetControlData(serverProfile: ServerProfile()), heatingGetDailyStatsData: HeatingGetDailyStatsData(serverProfile: ServerProfile()))
    }
}
