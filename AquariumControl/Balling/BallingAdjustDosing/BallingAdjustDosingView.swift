//
//  BallingAdjustDosingView.swift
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

/// A view for adjusting the Balling dosing configuration.
struct BallingAdjustDosingView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: BallingDosingDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider 
{
    /// The Balling set value being adjusted.
    @Binding var ballingSetVal: BallingSetVal
    /// The data provider for Balling dosing operations.
    var ballingDosingDataProvider: ViewModel
    /// The server profile data provider.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    
    /// State indicating if a saving operation is in progress.
    @State private var isSaving = false
    /// State indicating if a dosing execution command is in progress.
    @State private var isExecuting = false
    /// Message displayed in the success alert.
    @State private var successMessage = "Updated Balling dosing control parameters."
    /// State indicating if the success alert should be shown.
    @State private var showSuccessAlert = false
    /// The error message to display in case of failure.
    @State private var errorMessage: String?
    /// State indicating if the error alert should be shown.
    @State private var showErrorAlert = false

    /// The content and behavior of the view.
    var body: some View {
        VStack(spacing: 20) {
            Text("Balling Mineral Dosing Configuration")
                .font(.headline)
                .padding(.top)

            Text(ballingSetVal.profile.label)
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

            VStack(alignment: .leading, spacing: 10) {
                Text("Dosing Volume: \(ballingSetVal.profile.volume, specifier: "%.2f") ml/h")
                
                Slider(value: $ballingSetVal.profile.volume, in: 0.0...5.0) {
                    Text("Dosing Volume")
                }
            }
            .padding()

            Button {
                saveDosingConfiguration()
            } label: {
                if isSaving {
                    ProgressView()
                        .padding(.horizontal)
                } else {
                    Text("Set new value")
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(isSaving || isExecuting)

            Button {
                executeDosingProfile()
            } label: {
                if isExecuting {
                    ProgressView()
                        .padding(.horizontal)
                } else {
                    Text("Execute Balling profile")
                }
            }
            .buttonStyle(.bordered)
            .disabled(isSaving || isExecuting)
        }
        .padding()
        .alert("Success", isPresented: $showSuccessAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(successMessage)
        }
        .alert("Error", isPresented: $showErrorAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage ?? "Unknown error occurred.")
        }
    }
    
    /// Saves the current dosing configuration.
    private func saveDosingConfiguration() {
        isSaving = true
        Task {
            do {
                try await ballingDosingDataProvider.updateProfile(ballingSetVal: ballingSetVal)
                successMessage = "Updated Balling dosing control parameters."
                showSuccessAlert = true
            } catch {
                errorMessage = "Failed to update: \(error.localizedDescription)"
                showErrorAlert = true
            }
            isSaving = false
        }
    }

    /// Triggers immediate execution of the currently edited Balling dosing profile.
    private func executeDosingProfile() {
        isExecuting = true
        Task {
            do {
                try await ballingDosingDataProvider.executeProfile(pumpId: Int(ballingSetVal.profile.pumpId))
                successMessage = "Execution command sent."
                showSuccessAlert = true
            } catch {
                errorMessage = "Failed to execute: \(error.localizedDescription)"
                showErrorAlert = true
            }
            isExecuting = false
        }
    }
}

#if DEBUG
import PreviewSnapshots

/// Previews for the `BallingAdjustDosingView`.
@MainActor
struct BallingAdjustDosing_Previews: PreviewProvider {
    /// The previews to display.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The state used for previews.
    @MainActor
    struct PreviewState {
        var ballingSetVal = BallingSetVal(pumpId: 1, volume: 0.5, label: "PvLbl")
        var mockData = BallingDosingMockData()
    }
    
    /// The snapshots for previewing the view.
    @MainActor
    static var snapshots: PreviewSnapshots<PreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "BallingAdjustDosing - standard", state: PreviewState())
            ],
            configure: { state in
                BallingAdjustDosingView<BallingDosingMockData, ServerProfileMockData>(
                    ballingSetVal: .constant(state.ballingSetVal),
                    ballingDosingDataProvider: state.mockData
                ).environment(ServerProfileMockData())
            }
        )
    }
}
#endif
