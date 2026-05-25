//
//  HeatingControlView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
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
import SharedAquariumControl

struct HeatingControlView<ViewModel, ViewModelServerProfileData>: View where
    ViewModel: HeatingControlDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var heatingGetControlData: ViewModel
    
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
        var heatingGetControlData = heatingGetControlData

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

@MainActor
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
                HeatingControlView<HeatingControlMockData, ServerProfileMockData>(heatingGetControlData: state)
                    .environment(ServerProfileMockData())
            }
        )
    }
}
#endif
