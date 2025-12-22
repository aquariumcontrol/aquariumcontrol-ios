//
//  BallingAdjustDosing.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.08.23.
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

struct BallingAdjustDosingView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @Binding var ballingSetVal: BallingSetVal
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    
    // New state to manage UI feedback
    @State private var isSaving = false
    @State private var showSuccessAlert = false
    @State private var errorMessage: String?
    @State private var showErrorAlert = false

    var body: some View {
        VStack(spacing: 20) {
            Text("Balling Mineral Dosing Configuration")
                .font(.headline)
                .padding(.top)

            Text(ballingSetVal.label)
                .font(.subheadline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)

            VStack(alignment: .leading, spacing: 10) {
                Text("Dosing Volume: \(ballingSetVal.dosingVolume, specifier: "%.2f") ml/h")
                
                Slider(value: $ballingSetVal.dosingVolume, in: 0.0...5.0) {
                    Text("Dosing Volume") // Accessibility label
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
            .disabled(isSaving) // Prevent double-tapping
        }
        .padding()
        // Success Alert
        .alert("Success", isPresented: $showSuccessAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Updated Balling dosing control parameters.")
        }
        // Error Alert
        .alert("Error", isPresented: $showErrorAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage ?? "Unknown error occurred.")
        }
    }
    
    private func saveDosingConfiguration() {
        isSaving = true
        Task {
            do {
                try await BallingDosingService.updateDosing(
                    serverProfile: serverProfileData.serverProfileSelection,
                    ballingSetVal: ballingSetVal
                )
                showSuccessAlert = true
            } catch {
                errorMessage = "Failed to update: \(error.localizedDescription)"
                showErrorAlert = true
            }
            isSaving = false
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct BallingAdjustDosing_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<BallingSetVal> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "BallingAdjustDosing - standard",
                    state: BallingSetVal(pumpId: 1, dosingVolume: 0.5, label: "PvLbl")
                )
            ],
            configure: { state in
                BallingAdjustDosingView<ServerProfileMockData>(
                    ballingSetVal: .constant(state)
                ).environmentObject(ServerProfileMockData())
            }
        )
    }
}
#endif
