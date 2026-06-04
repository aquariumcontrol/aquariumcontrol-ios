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

/// A view for controlling ventilation settings.
struct VentilationControlView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: VentilationControlDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    /// The server profile data provider.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    
    /// The ventilation control data provider.
    var ventilationGetControlData: ViewModel

    // UI State
    /// Indicates whether a save operation is in progress.
    @State private var isSaving = false
    
    /// The currently active alert.
    @State private var activeAlert: ActiveAlert?

    /// The minimum value for the temperature slider.
    let sliderMinVal = Double(20.0)
    
    /// The maximum value for the temperature slider.
    let sliderMaxVal = Double(30.0)
    
    /// Represents the different types of alerts that can be shown.
    enum ActiveAlert: Identifiable {
        /// A success alert.
        case success
        /// An error alert with a message.
        case error(String)
        
        /// The identifier for the alert.
        var id: String {
            switch self {
            case .success: return "success"
            case .error(let msg): return msg
            }
        }
    }
    
    /// The body of the ventilation control view.
    var body: some View {
        @Bindable var provider = ventilationGetControlData
        
        VStack(spacing: 20) {
            Text("Ventilation control")
                .font(.headline)
            
            VStack(spacing: 5) {
                Text("Switch off temperature = \(provider.ventilationSwitchOffTemp, specifier: "%.1f")°C")
                Text("Switch on temperature = \(provider.ventilationSwitchOnTemp, specifier: "%.1f")°C")
            }
            
            RangedValueSliderView(
                sliderLowVal: $provider.ventilationSwitchOffTemp,
                sliderHighVal: $provider.ventilationSwitchOnTemp,
                sliderMinVal: sliderMinVal,
                sliderMaxVal: sliderMaxVal
            )
            .frame(height: 100.0)
            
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
            .disabled(isSaving)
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
    
    /// Updates the ventilation settings by saving them to the data provider.
    private func updateSettings() {
        isSaving = true
        Task {
            do {
                try await ventilationGetControlData.saveSetVals()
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

/// Previews for `VentilationControlView`.
@MainActor
struct VentilationControl_Previews: PreviewProvider {
    /// The previews for `VentilationControlView`.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshot configurations for `VentilationControlView`.
    @MainActor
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
