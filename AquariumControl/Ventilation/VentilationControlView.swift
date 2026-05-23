//
//  VentilationControlView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import SwiftUI

struct VentilationControlView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: VentilationControlDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var ventilationGetControlData: ViewModel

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
        @Bindable
        var ventilationGetControlData = ventilationGetControlData
        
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

@MainActor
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
                VentilationControlView<VentilationControlMockData, ServerProfileMockData>(ventilationGetControlData: state)
                    .environment(ServerProfileMockData())
            }
        )
    }
}
#endif
