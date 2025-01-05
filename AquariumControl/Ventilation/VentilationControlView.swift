//
//  VentilationControlView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import SwiftUI

struct VentilationControlView<ViewModel>: View where ViewModel: VentilationControlDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @State private var showExecutionAlertNotification = Bool(false)
    @ObservedObject var ventilationGetControlData: ViewModel

    let sliderMinVal = Double(20.0)
    let sliderMaxVal = Double(30.0)
    
    var body: some View {
        VStack {
            Text("Ventilation control")
                .font(.headline)
            if (ventilationGetControlData.ventilationControlData.isEmpty) {
                Text("Error: Could not retrieve set values.")
            }
            else {
                let ventilationSwitchOffTempString = String(format: "%.1f", ventilationGetControlData.ventilationSwitchOffTemp)
                let ventilationSwitchOnTempString = String(format: "%.1f", ventilationGetControlData.ventilationSwitchOnTemp)
                Text("Switch off temperature=\(ventilationSwitchOffTempString)°C")
                Text("Switch on temperature=\(ventilationSwitchOnTempString)°C")
                RangedValueSliderView(sliderLowVal: $ventilationGetControlData.ventilationSwitchOffTemp, sliderHighVal: $ventilationGetControlData.ventilationSwitchOnTemp, sliderMinVal: sliderMinVal, sliderMaxVal: sliderMaxVal)
                    .frame(height: CGFloat(100.0))
            }
            Button("Update ventilation control parameter") {
                _ = VentilationControlPostData(serverProfile: serverProfileData.serverProfileSelection, ventilationSwitchOffTemp: ventilationGetControlData.ventilationSwitchOffTemp, ventilationSwitchOnTemp: ventilationGetControlData.ventilationSwitchOnTemp)
                showExecutionAlertNotification = true
            }
            .buttonStyle(.bordered)
            .padding()
            .alert("Updated ventilation control parameters", isPresented: $showExecutionAlertNotification) {
                // giving feedback to user that something happened
                Button("OK", role: .cancel) { }
            }
        }
        .border(.primary)
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct VentilationControl_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<VentilationControlMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "VentilationControlView - standard", state: VentilationControlMockData())
            ],
            configure: { state in
                VentilationControlView(ventilationGetControlData: VentilationControlMockData())
            }
        )
    }
}
#endif
