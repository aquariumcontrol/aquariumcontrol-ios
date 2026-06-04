//
//  HeatingControlView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.2023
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

/// A view for controlling aquarium heating settings.
struct HeatingControlView<ViewModel, ViewModelServerProfileData>: View where
    ViewModel: HeatingControlDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    /// Environment property for server profile data.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    /// Provider for heating control data.
    var heatingGetControlData: ViewModel
    
    // UI State
    /// State indicating if updates are being saved.
    @State private var isSaving = false
    /// The currently active alert.
    @State private var activeAlert: ActiveAlert?
    
    /// Minimum value for the temperature slider.
    let sliderMinVal = Double(20.0)
    /// Maximum value for the temperature slider.
    let sliderMaxVal = Double(30.0)
    
    /// Possible alerts shown by the view.
    enum ActiveAlert: Identifiable {
        /// Indicates success.
        case success
        /// Indicates an error with a message.
        case error(String)
        /// Unique identifier for the alert.
        var id: String {
            switch self {
            case .success: return "success"
            case .error(let msg): return msg
            }
        }
    }
    
    /// The content and behavior of the view.
    var body: some View {
        
        @Bindable var provider = heatingGetControlData

        VStack(spacing: 20) {
            Text("Heating control")
                .font(.headline)
            
            if provider.heatingControlData.isEmpty {
                Text("Error: Could not retrieve set values.")
                    .foregroundColor(.secondary)
            } else {
                VStack(spacing: 5) {
                    Text("Switch off temperature = \(provider.heatingSwitchOffTemperature, specifier: "%.1f")°C")
                    Text("Switch on temperature = \(provider.heatingSwitchOnTemperature, specifier: "%.1f")°C")
                }
                
                RangedValueSliderView(
                    sliderLowVal: $provider.heatingSwitchOnTemperature,
                    sliderHighVal: $provider.heatingSwitchOffTemperature,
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
            .disabled(isSaving || provider.heatingControlData.isEmpty)
        }
        .padding()
        .border(.secondary) 
        .alert(item: $activeAlert) { alert in
            switch alert {
            case .success:
                return Alert(title: Text("Success"), message: Text("Updated heating control parameters."), dismissButton: .default(Text("OK")))
            case .error(let msg):
                return Alert(title: Text("Error"), message: Text(msg), dismissButton: .cancel())
            }
        }
    }
    
    /// Triggers the update of heating parameters.
    private func updateHeatingParameters() {
        isSaving = true
        Task {
            do {
                try await heatingGetControlData.save()
                activeAlert = .success
            } catch {
                activeAlert = .error(error.localizedDescription)
            }
            isSaving = false
        }
    }
}

#if DEBUG
import PreviewSnapshots

/// Preview provider for `HeatingControlView`.
@MainActor
struct HeatingControl_Previews: PreviewProvider {
    /// The previews for `HeatingControlView`.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// State for the `HeatingControlView` preview.
    @MainActor
    struct PreviewState {
        /// Mock data provider for heating control.
        var mockData = HeatingControlMockData()
    }
    
    /// Snapshots for the preview configurations.
    @MainActor static var snapshots: PreviewSnapshots<PreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "HeatingControlView - standard", state: PreviewState())
            ],
            configure: { state in
                HeatingControlView<HeatingControlMockData, ServerProfileMockData>(heatingGetControlData: state.mockData)
                    .environment(ServerProfileMockData())
            }
        )
    }
}
#endif
