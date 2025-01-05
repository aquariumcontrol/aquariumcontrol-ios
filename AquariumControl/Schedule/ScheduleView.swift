//
//  Schedule.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

import SwiftUI

struct ScheduleView<ViewModel>: View where ViewModel: ScheduleDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var scheduleGetData: ViewModel
    @State private var showExecutionAlertNotification = Bool(false)

    init(scheduleGetData: ViewModel) {
        self.scheduleGetData = scheduleGetData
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
                VStack {
                    VStack {
                        Text("Balling mineral dosing")
                        RangedTimeSliderView(sliderStartTime: $scheduleGetData.scheduleBalling.startTime, sliderStopTime: $scheduleGetData.scheduleBalling.stopTime)
                        Toggle("Activate limitation", isOn: $scheduleGetData.scheduleBalling.isActive)
                    }
                    .padding()
                    .border(.primary)
                    VStack {
                        Text("Refill control")
                        RangedTimeSliderView(sliderStartTime: $scheduleGetData.scheduleRefill.startTime, sliderStopTime: $scheduleGetData.scheduleRefill.stopTime)
                        Toggle("Activate limitation", isOn: $scheduleGetData.scheduleRefill.isActive)
                    }
                    .padding()
                    .border(.primary)
                    VStack {
                        Text("Ventilation control")
                        RangedTimeSliderView(sliderStartTime: $scheduleGetData.scheduleVentilation.startTime, sliderStopTime: $scheduleGetData.scheduleVentilation.stopTime)
                        Toggle("Activate limitation", isOn: $scheduleGetData.scheduleVentilation.isActive)
                    }
                    .padding()
                    .border(.primary)
                    VStack {
                        Text("Heating control")
                        RangedTimeSliderView(sliderStartTime: $scheduleGetData.scheduleHeating.startTime, sliderStopTime: $scheduleGetData.scheduleHeating.stopTime)
                        Toggle("Activate limitation", isOn: $scheduleGetData.scheduleHeating.isActive)
                    }
                    .padding()
                    .border(.primary)
                }
                .onTapGesture(count: 2) {
                    if let serverProfile = serverProfileData.serverProfileSelection {
                        // Force a refresh of ScheduleGetData
                        serverProfileData.serverProfileSelection = nil
                        serverProfileData.serverProfileSelection = serverProfile
                    }
                }
            }
            Button("Update schedule") {
                _ = SchedulePostData(serverProfile: serverProfileData.serverProfileSelection, ballingScheduleData: scheduleGetData.scheduleBalling, refillScheduleData: scheduleGetData.scheduleRefill, ventilationScheduleData: scheduleGetData.scheduleVentilation, heatingScheduleData: scheduleGetData.scheduleHeating)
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

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct Schedule_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<ScheduleMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "ScheduleView - standard", state: ScheduleMockData())
            ],
            configure: { state in
                ScheduleView(scheduleGetData: state)
            }
        )
    }
}
#endif
