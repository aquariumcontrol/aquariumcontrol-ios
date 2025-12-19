//
//  VentilationControlView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import SwiftUI

struct VentilationControlView<ViewModel>: View where ViewModel: VentilationControlDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var ventilationGetControlData: ViewModel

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
            Text("Ventilation control")
                .font(.headline)
            
            if ventilationGetControlData.ventilationControlData.isEmpty {
                Text("Error: Could not retrieve set values.")
                    .foregroundColor(.secondary)
            } else {
                VStack(spacing: 5) {
                    Text("Switch off temperature = \(ventilationGetControlData.ventilationSwitchOffTemperature, specifier: "%.1f")°C")
                    Text("Switch on temperature = \(ventilationGetControlData.ventilationSwitchOnTemperature, specifier: "%.1f")°C")
                }
                
                RangedValueSliderView(
                    sliderLowVal: $ventilationGetControlData.ventilationSwitchOffTemperature,
                    sliderHighVal: $ventilationGetControlData.ventilationSwitchOnTemperature,
                    sliderMinVal: sliderMinVal,
                    sliderMaxVal: sliderMaxVal
                )
                .frame(height: 100.0)
            }
            
            Button {
                updateSettings()
            } label: {
                if isSaving {
                    ProgressView()
                } else {
                    Text("Update ventilation control parameter")
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(isSaving || ventilationGetControlData.ventilationControlData.isEmpty)
        }
        .padding()
        .border(.secondary)
        .alert(item: $activeAlert) { alert in
            switch alert {
            case .success:
                return Alert(title: Text("Success"), message: Text("Updated ventilation parameters."), dismissButton: .default(Text("OK")))
            case .error(let msg):
                return Alert(title: Text("Error"), message: Text(msg), dismissButton: .cancel())
            }
        }
    }
    
    private func updateSettings() {
        isSaving = true
        Task {
            do {
                try await VentilationControlService.updateVentilationParameters(
                    serverProfile: serverProfileData.serverProfileSelection,
                    switchOnTemp: ventilationGetControlData.ventilationSwitchOnTemperature,
                    switchOffTemp: ventilationGetControlData.ventilationSwitchOffTemperature
                )
                activeAlert = .success
                // Refresh data to confirm
                await ventilationGetControlData.loadData()
            } catch {
                activeAlert = .error(error.localizedDescription)
            }
            isSaving = false
        }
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
