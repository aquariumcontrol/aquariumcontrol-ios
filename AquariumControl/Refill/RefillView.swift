//
//  RefillView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.08.23.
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

struct RefillView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    
    // UI State
    @State private var isBusy = false
    @State private var activeAlert: ActiveAlert?
    
    enum ActiveAlert: Identifiable {
        case success(String)
        case error(String)
        var id: String {
            switch self {
            case .success(let s): return s
            case .error(let s): return s
            }
        }
    }

    var body: some View {
        NavigationStack {
            List {
                // MARK: - History Links
                // Note: Instantiating ViewModels here works but ideally they should be StateObjects or passed in.
                // Kept as-is to match your architecture.
                NavigationLink(
                    destination: RefillHistoryView<RefillHistoryGetData, ViewModelServerProfileData>(
                        refillHistoryGetData: RefillHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: .Day),
                        scope: .Day
                    )
                ) {
                    Text("View refill events of last 24h")
                        .foregroundColor(.blue)
                }
                
                NavigationLink(
                    destination: RefillHistoryView<RefillHistoryGetData, ViewModelServerProfileData>(
                        refillHistoryGetData: RefillHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: .Week),
                        scope: .Week
                    )
                ) {
                    Text("View refill events of last 7 days")
                        .foregroundColor(.blue)
                }
                
                // MARK: - Control Buttons
                Section("Controls") {
                    Button("Start refill control") {
                        performCommand(.Start, successMessage: "Requested controller to start refill control")
                    }
                    .disabled(isBusy)
                    
                    Button("Stop refill control") {
                        performCommand(.Stop, successMessage: "Requested controller to stop refill control")
                    }
                    .disabled(isBusy)
                    
                    Button("Reset errors") {
                        performCommand(.ResetErrors, successMessage: "Requested controller to reset errors")
                    }
                    .disabled(isBusy)
                }
            }
            .navigationTitle("Refill")
            .disabled(isBusy)
            .alert(item: $activeAlert) { alert in
                switch alert {
                case .success(let msg):
                    return Alert(title: Text("Success"), message: Text(msg), dismissButton: .default(Text("OK")))
                case .error(let msg):
                    return Alert(title: Text("Error"), message: Text(msg), dismissButton: .cancel())
                }
            }
        }
    }
    
    // Helper to handle commands
    private func performCommand(_ command: RefillCommand, successMessage: String) {
        isBusy = true
        Task {
            do {
                try await RefillService.sendCommand(
                    serverProfile: serverProfileData.serverProfileSelection,
                    command: command
                )
                activeAlert = .success(successMessage)
            } catch {
                activeAlert = .error(error.localizedDescription)
            }
            isBusy = false
        }
    }
}

// Previews
#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct Refill_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<RefillPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "Refill - standard", state: RefillPreviewState())
            ],
            configure: { state in
                RefillView<ServerProfileMockData>()
                    .environment(ServerProfileMockData())
            }
        )
    }
    
    struct RefillPreviewState {
        var dummy = Int(0)
    }
}
#endif
