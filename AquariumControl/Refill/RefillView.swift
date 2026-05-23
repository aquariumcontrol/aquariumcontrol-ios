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
import SharedAquariumControl

struct RefillView<ViewModel, ViewModelServerProfileData>: View where ViewModel: RefillStateDataProvider, ViewModelServerProfileData: ServerProfileDataProvider {
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    @Environment(\.colorScheme) var colorScheme
    var refillStateGetData: ViewModel
    var initialDate: Date
    
    // UI State
    @State private var controllerStatus: String = "ACTIVE"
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

    init(refillStateGetData: ViewModel, initialDate: Date) {
        self.refillStateGetData = refillStateGetData
        self.initialDate = initialDate
    }
    
    var body: some View {
        @Bindable var refillStateGetData = refillStateGetData
        NavigationStack {
            List {
                // MARK: - Status Label Section
                Section {
                    statusLabel
                }
                .listRowBackground(Color.clear) // Removes the white row box
                .listRowInsets(EdgeInsets())    // Allows the label to take full width
                
                // MARK: - History Links
                // Note: Instantiating ViewModels here works but ideally they should be StateObjects or passed in.
                // Kept as-is to match your architecture.
                NavigationLink(
                    destination: RefillHistoryView<PagedHistoryGetData<RefillEvent>, ViewModelServerProfileData>(
                        refillHistoryGetData: PagedHistoryGetData<RefillEvent>(
                            serverProfile: serverProfileData.serverProfileSelection, 
                            initialDate: initialDate,
                            action: "load_refill_log",
                            startAction: "load_refill_log_start"
                        )
                    )
                ) {
                    Text("View refill events history")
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
            .onAppear() {
                Task {
                    await refillStateGetData.loadData()
                }
            }
            .refreshable {
                await refillStateGetData.loadData()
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
    
    // MARK: - Status Label Component
    private var statusLabel: some View {
        Text(refillStateGetData.refillState.name)
            .font(.system(size: 55, weight: .heavy, design: .default))
            .kerning(2)
            .foregroundColor(colorScheme == .dark ? .white : Color(white: 0.13))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(labelBackgroundColor)
            .cornerRadius(12)
            .padding(.horizontal) // Adds spacing from screen edges
    }
    
    // Helper to calculate background color based on appearance
    private var labelBackgroundColor: Color {
        if colorScheme == .dark {
            // Dark Mode: Muted Dark Purple/Grey
            return Color(red: 0.28, green: 0.28, blue: 0.35)
        } else {
            // Light Mode: Very Light Lavender/Purple
            return Color(red: 0.90, green: 0.88, blue: 0.98)
        }
    }    
}

// Previews
#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct Refill_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<PreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "Refill - active", state: PreviewState(refillState: .active)),
                .init(name: "Refill - error", state: PreviewState(refillState: .error)),
                .init(name: "Refill - stopped", state: PreviewState(refillState: .stopped)),
                .init(name: "Refill - unknown", state: PreviewState(refillState: .unknown))
            ],
            configure: { state in
                RefillView<RefillStateMockData, ServerProfileMockData>(
                    refillStateGetData: state.mockData,
                    initialDate: Date()
                ).environment(ServerProfileMockData())
            }
        )
    }
    
        @MainActor
    struct PreviewState {
        let mockData: RefillStateMockData
        init(refillState: SharedAquariumControl.RefillState) {
            self.mockData = RefillStateMockData(mockRefillState: refillState)
        }
    }
}
#endif
