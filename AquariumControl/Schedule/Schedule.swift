//
//  Schedule.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

import SwiftUI

struct Schedule: View {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var scheduleGetData: ScheduleGetData
    @State private var showExecutionAlertNotification = Bool(false)

    private let dateFormatter: DateFormatter

    init(scheduleGetData: ScheduleGetData) {
        self.scheduleGetData = scheduleGetData
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
    }
    
    
    var body: some View {
        VStack {
            Text("Schedule")
                .font(.headline)
            Text("Time limitation for device actuation")
                .font(.caption)
            if (scheduleGetData.scheduleData.isEmpty) {
                Text("Error: Could not retrieve schedule values.")
            }
            else {
                Text("Balling mineral dosing")
                //let ballingStartTime = dateFormatter(
                //let ballingStopTime =
                //Text("Balling mineral dosing start time:\()")
                //Text("Balling mineral dosing stop time:\()")
                //RangedSliderView(sliderLowVal: $heatingGetControlData.heatingSwitchOnTemp, sliderHighVal: $heatingGetControlData.heatingSwitchOffTemp, sliderMinVal: 20.0, sliderMaxVal: 30.0)
                Text("Refill control")
                //let refillControlStartTime = dateFormatter(
                //let refillControlStopTime =
                //Text("Refill control start time:\()")
                //Text("Refill control stop time:\()")
                //RangedSliderView(sliderLowVal: $heatingGetControlData.heatingSwitchOnTemp, sliderHighVal: $heatingGetControlData.heatingSwitchOffTemp, sliderMinVal: 20.0, sliderMaxVal: 30.0)
                Text("Ventilation control")
                //let ventilationControlStartTime = dateFormatter(
                //let ventilationControlStopTime =
                //Text("Ventilation control start time:\()")
                //Text("Ventilation control stop time:\()")
                //RangedSliderView(sliderLowVal: $heatingGetControlData.heatingSwitchOnTemp, sliderHighVal: $heatingGetControlData.heatingSwitchOffTemp, sliderMinVal: 20.0, sliderMaxVal: 30.0)
            }
            Button("Update schedule") {
//                _ = SchedulePostData(serverProfile: serverProfileData.serverProfileSelection, heatingSwitchOffTemp: heatingGetControlData.heatingSwitchOffTemp, heatingSwitchOnTemp: heatingGetControlData.heatingSwitchOnTemp)
                showExecutionAlertNotification = true
            }
                .buttonStyle(.bordered)
                .alert("Updated schedule", isPresented: $showExecutionAlertNotification) {
                    // giving feedback to user that something happened
                    Button("OK", role: .cancel) { }
                }
        }
        .padding()
    }
}

struct Schedule_Previews: PreviewProvider {
    static var previews: some View {
        Schedule(scheduleGetData: ScheduleGetData(serverProfile: ServerProfile()))
    }
}
