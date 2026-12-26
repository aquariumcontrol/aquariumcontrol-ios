//
//  VentilationView.swift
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

/// A view that displays ventilation control settings and information.
// [impl->SW_REQ__ios__ui_ventilation_manager]
struct VentilationView<ViewModelVentilationControl, ViewModelServerProfileData>: View where 
    ViewModelVentilationControl: VentilationControlDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider 
{
    /// The ventilation control data provider.
    var ventilationGetControlData: ViewModelVentilationControl
    
    /// The server profile data provider.
    @Environment(ViewModelServerProfileData.self) var serverProfileData

    /// The body of the ventilation view.
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    VentilationControlView<ViewModelVentilationControl, ViewModelServerProfileData>(ventilationGetControlData: ventilationGetControlData)
                }
                .padding()
            }
            .navigationTitle("Ventilation")
            .onAppear {
                Task {
                    await ventilationGetControlData.loadData()
                }
            }
            .refreshable {
                await ventilationGetControlData.loadData()
            }
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// Previews for `VentilationView`.
@MainActor
struct Ventilation_Previews: PreviewProvider {
    /// The previews for `VentilationView`.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshot configurations for `VentilationView`.
    @MainActor
    static var snapshots: PreviewSnapshots<VentilationPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "VentilationView - standard", state: VentilationPreviewState()),
            ],
            configure: { state in
                VentilationView<VentilationControlMockData, ServerProfileMockData>(
                    ventilationGetControlData: state.ventilationGetControlData
                )
                .environment(ServerProfileMockData())
            }
        )
    }
    
    /// Represents the state used for previews.
    @MainActor
    struct VentilationPreviewState {
        /// The mock ventilation control data provider.
        var ventilationGetControlData = VentilationControlMockData()
    }
}
#endif
