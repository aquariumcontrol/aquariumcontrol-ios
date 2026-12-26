//
//  RefillView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

/*
 * Copyright 2025 Uwe Martin
 * 
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in this Software without restriction, including without limitation the rights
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

/// A view for displaying and controlling the refill system state.
// [impl->SW_REQ__ios__ui_refill_manager]
struct RefillView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: RefillStateDataProvider, 
    ViewModelServerProfileData: ServerProfileDataProvider 
{
    /// The environment data for the server profile.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    /// The color scheme of the environment.
    @Environment(\.colorScheme) var colorScheme
    /// The data provider for the refill state.
    var refillStateGetData: ViewModel
    /// The initial date used for history fetching.
    var initialDate: Date
    
    // UI State
    /// A Boolean indicating whether a command is currently being executed.
    @State private var isBusy = false
    /// The currently active alert, if any.
    @State private var activeAlert: ActiveAlert?
    
    /// An enumeration representing the different types of alerts that can be shown.
    enum ActiveAlert: Identifiable {
        /// A success alert with a message.
        case success(String)
        /// An error alert with a message.
        case error(String)
        
        /// The unique identifier for the alert.
        var id: String {
            switch self {
            case .success(let s): return "success-\(s)"
            case .error(let s): return "error-\(s)"
            }
        }
    }

    /// Initializes the refill view.
    /// - Parameters:
    ///   - refillStateGetData: The data provider for the refill state.
    ///   - initialDate: The initial date to use when fetching history.
    init(refillStateGetData: ViewModel, initialDate: Date) {
        self.refillStateGetData = refillStateGetData
        self.initialDate = initialDate
    }
    
    /// The body of the view.
    var body: some View {
        @Bindable var provider = refillStateGetData
        NavigationStack {
            List {
                Section {
                    statusLabel
                }
                .listRowBackground(Color.clear)
                .listRowInsets(EdgeInsets())
                
                NavigationLink(
                    destination: RefillHistoryView<PagedHistoryGetData<RefillEvent>, ViewModelServerProfileData>(
                        refillHistoryGetData: PagedHistoryGetData<RefillEvent>(
                            initialDate: initialDate,
                            fetchStartDate: {
                                let repo = DependencyInjection.shared.refillHistoryRepository
                                guard let startMs = try await repo.getHistoryStart() else { return nil }
                                return Date(timeIntervalSince1970: Double(startMs.int64Value) / 1000.0)
                            },
                            fetchEventsForDate: { dateMs in
                                let repo = DependencyInjection.shared.refillHistoryRepository
                                let items = try await repo.getHistory(date: dateMs)
                                return items.compactMap { $0 as? RefillHistoryLogEntry }.map(RefillEvent.init(event:))
                            }
                        )
                    )
                ) {
                    Text("View refill events history")
                        .foregroundColor(.blue)
                }
                
                Section("Controls") {
                    Button("Start refill control") {
                        Task { await performCommand(action: provider.sendStartRequest, message: "Requested controller to start refill control") }
                    }
                    .disabled(isBusy)
                    
                    Button("Stop refill control") {
                        Task { await performCommand(action: provider.sendStopRequest, message: "Requested controller to stop refill control") }
                    }
                    .disabled(isBusy)
                    
                    Button("Reset errors") {
                        Task { await performCommand(action: provider.sendResetRequest, message: "Requested controller to reset errors") }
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
                    await provider.loadData()
                }
            }
            .refreshable {
                await provider.loadData()
            }
        }
    }
    
    /// Executes a given command asynchronously and updates the UI state accordingly.
    /// - Parameters:
    ///   - action: The async action closure to perform.
    ///   - message: The success message to display on completion.
    private func performCommand(action: @MainActor @escaping () async throws -> Void, message: String) async {
        isBusy = true
        do {
            try await action()
            activeAlert = .success(message)
        } catch {
            activeAlert = .error(error.localizedDescription)
        }
        isBusy = false
    }
    
    /// A view representing the current status label.
    private var statusLabel: some View {
        Text(refillStateGetData.refillState.name)
            .font(.system(size: 55, weight: .heavy, design: .default))
            .kerning(2)
            .foregroundColor(colorScheme == .dark ? .white : Color(white: 0.13))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(labelBackgroundColor)
            .cornerRadius(12)
            .padding(.horizontal)
    }
    
    /// The background color for the status label.
    private var labelBackgroundColor: Color {
        if colorScheme == .dark {
            return Color(red: 0.28, green: 0.28, blue: 0.35)
        } else {
            return Color(red: 0.90, green: 0.88, blue: 0.98)
        }
    }    
}

#if DEBUG
import PreviewSnapshots

/// A preview provider for `RefillView`.
@MainActor
struct Refill_Previews: PreviewProvider {
    /// The previews for `RefillView`.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for the preview.
    @MainActor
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
    
    /// The state for the refill view preview.
    @MainActor
    struct PreviewState {
        /// The mock data provider.
        let mockData: RefillStateMockData
        
        /// Initializes the preview state with a specific refill state.
        /// - Parameter refillState: The simulated refill state.
        init(refillState: SharedAquariumControl.RefillState) {
            self.mockData = RefillStateMockData(mockRefillState: refillState)
        }
    }
}
#endif
