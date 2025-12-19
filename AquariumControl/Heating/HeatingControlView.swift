//
//  HeatingControlView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI

//
//  HeatingControlView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI

struct HeatingControlView<ViewModel>: View where ViewModel: HeatingControlDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var heatingGetControlData: ViewModel
    
    // UI State
    @State private var isSaving = false
    @State private var activeAlert: ActiveAlert?
    
    let sliderMinVal = Double(20.0)
    let sliderMaxVal = Double(30.0)
    
    enum ActiveAlert: Identifiable {
        case success
        case error(String)
        var id: String {
            switch self {
            case .success: return "success"
            case .error(let msg): return msg
            }
        }
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Heating control")
                .font(.headline)
            
            if heatingGetControlData.heatingControlData.isEmpty {
                Text("Error: Could not retrieve set values.")
                    .foregroundColor(.secondary)
            } else {
                VStack(spacing: 5) {
                    Text("Switch off temperature = \(heatingGetControlData.heatingSwitchOffTemperature, specifier: "%.1f")°C")
                    Text("Switch on temperature = \(heatingGetControlData.heatingSwitchOnTemperature, specifier: "%.1f")°C")
                }
                
                RangedValueSliderView(
                    sliderLowVal: $heatingGetControlData.heatingSwitchOnTemperature,
                    sliderHighVal: $heatingGetControlData.heatingSwitchOffTemperature,
                    sliderMinVal: sliderMinVal,
                    sliderMaxVal: sliderMaxVal
                )
                .frame(height: 100.0)
            }
            
            Button {
                updateHeatingParameters()
            } label: {
                if isSaving {
                    ProgressView()
                } else {
                    Text("Update heating control parameter")
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(isSaving || heatingGetControlData.heatingControlData.isEmpty)
        }
        .padding()
        .border(.secondary) // Changed from .primary for a softer look
        .alert(item: $activeAlert) { alert in
            switch alert {
            case .success:
                return Alert(title: Text("Success"), message: Text("Updated heating control parameters."), dismissButton: .default(Text("OK")))
            case .error(let msg):
                return Alert(title: Text("Error"), message: Text(msg), dismissButton: .cancel())
            }
        }
    }
    
    private func updateHeatingParameters() {
        isSaving = true
        Task {
            do {
                try await HeatingControlService.updateHeatingParameters(
                    serverProfile: serverProfileData.serverProfileSelection,
                    switchOnTemp: heatingGetControlData.heatingSwitchOnTemperature,
                    switchOffTemp: heatingGetControlData.heatingSwitchOffTemperature
                )
                activeAlert = .success
                
                // Optionally refresh data to confirm
                await heatingGetControlData.loadData()
                
            } catch {
                activeAlert = .error(error.localizedDescription)
            }
            isSaving = false
        }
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
