//
//  HeatingControlView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI

struct HeatingControlView<ViewModel>: View where ViewModel: HeatingControlDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @State private var showExecutionAlertNotification = Bool(false)
    @ObservedObject var heatingGetControlData: ViewModel

    let sliderMinVal = Double(20.0)
    let sliderMaxVal = Double(30.0)
    
    var body: some View {
        VStack {
            Text("Heating control")
                .font(.headline)
            if (heatingGetControlData.heatingControlData.isEmpty) {
                Text("Error: Could not retrieve set values.")
            }
            else {
                let heatingSwitchOffTempString = String(format: "%.1f", heatingGetControlData.heatingSwitchOffTemp)
                let heatingSwitchOnTempString = String(format: "%.1f", heatingGetControlData.heatingSwitchOnTemp)
                Text("Switch off temperature=\(heatingSwitchOffTempString)°C")
                Text("Switch on temperature=\(heatingSwitchOnTempString)°C")
                RangedValueSliderView(sliderLowVal: $heatingGetControlData.heatingSwitchOnTemp, sliderHighVal: $heatingGetControlData.heatingSwitchOffTemp, sliderMinVal: sliderMinVal, sliderMaxVal: sliderMaxVal)
                    .frame(height: CGFloat(100.0))
            }
            Button("Update heating control parameter") {
                _ = HeatingControlPostData(serverProfile: serverProfileData.serverProfileSelection, heatingSwitchOffTemp: heatingGetControlData.heatingSwitchOffTemp, heatingSwitchOnTemp: heatingGetControlData.heatingSwitchOnTemp)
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
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct HeatingControl_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<HeatingControlMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "HeatingControlView - standard", state: HeatingControlMockData())
            ],
            configure: { state in
                HeatingControlView(heatingGetControlData: HeatingControlMockData())
            }
        )
    }
}
#endif
