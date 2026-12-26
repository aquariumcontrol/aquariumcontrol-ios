//
//  ScheduleView.swift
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

/// A view that displays and allows editing of the actuator schedule.
// [impl->SW_REQ__ios__ui_schedule_manager]
struct ScheduleView<ViewModel, ViewModelServerProfileData>: View where
    ViewModel: ScheduleDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    /// The server profile data provider.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    
    /// The data provider for the schedule.
    var scheduleGetData: ViewModel
    
    /// A Boolean value that indicates whether the schedule is currently being saved.
    @State private var isSaving = false
    
    /// The currently active alert.
    @State private var activeAlert: ActiveAlert?
    
    /// An enumeration representing the different types of alerts that can be shown.
    enum ActiveAlert: Identifiable {
        /// An alert indicating that the schedule was updated successfully.
        case success
        /// An alert indicating that an error occurred while updating the schedule.
        case error(String)
        
        /// A unique identifier for the alert.
        var id: String {
            switch self {
            case .success: return "success"
            case .error(let msg): return msg
            }
        }
    }

    /// Initializes a new schedule view with the specified data provider.
    ///
    /// - Parameter scheduleGetData: The data provider to use for the schedule.
    init(scheduleGetData: ViewModel) {
        self.scheduleGetData = scheduleGetData
    }
    
    /// The content and behavior of the view.
    var body: some View {
        NavigationStack {
            VStack(spacing: 15) {
                Text("Time limitation for device actuation")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                if scheduleGetData.scheduleData.isEmpty {
                    ProgressView("Loading...")
                        .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 20) {
                            // Balling
                            ScheduleItemView(title: "Balling mineral dosing", data: binding(for: \.scheduleBalling))
                            
                            // Refill
                            ScheduleItemView(title: "Refill control", data: binding(for: \.scheduleRefill))
                            
                            // Ventilation
                            ScheduleItemView(title: "Ventilation control", data: binding(for: \.scheduleVentilation))
                            
                            // Heating
                            ScheduleItemView(title: "Heating control", data: binding(for: \.scheduleHeating))
                        }
                        .padding()
                    }
                }
                
                Button {
                    updateSchedule()
                } label: {
                    if isSaving {
                        ProgressView()
                    } else {
                        Text("Update schedule")
                    }
                }
                .buttonStyle(.borderedProminent)
                .disabled(isSaving || scheduleGetData.scheduleData.isEmpty)
                .padding(.bottom)
            }
            .navigationTitle("Actuator schedule")
            .alert(item: $activeAlert) { alert in
                switch alert {
                case .success:
                    return Alert(title: Text("Success"), message: Text("Schedule updated successfully."), dismissButton: .default(Text("OK")))
                case .error(let msg):
                    return Alert(title: Text("Error"), message: Text(msg), dismissButton: .cancel())
                }
            }
            .onAppear() {
                Task {
                    await scheduleGetData.loadData()
                }
            }
            .refreshable {
                await scheduleGetData.loadData()
            }
        }
    }
    
    /// Updates the schedule by saving the current state to the data provider.
    private func updateSchedule() {
        isSaving = true
        Task {
            do {
                // If the ViewModel is our new ScheduleGetData, use its save() method
                if let concreteViewModel = scheduleGetData as? ScheduleGetData {
                    try await concreteViewModel.save()
                    activeAlert = .success
                } else {
                    // This fallback would be for mock/other providers if they don't implement save
                    activeAlert = .error("Save not supported for this provider.")
                }
            } catch {
                activeAlert = .error(error.localizedDescription)
            }
            isSaving = false
        }
    }
}

/// An extension of `ScheduleView` providing helper methods.
extension ScheduleView {
    /// Creates a binding for a property of the data provider.
    ///
    /// - Parameter keyPath: The key path to the property.
    /// - Returns: A binding to the property.
    private func binding(for keyPath: ReferenceWritableKeyPath<ViewModel, ScheduleUiData>) -> Binding<ScheduleUiData> {
        Binding(
            get: { scheduleGetData[keyPath: keyPath] },
            set: { scheduleGetData[keyPath: keyPath] = $0 }
        )
    }
}

#if DEBUG
import PreviewSnapshots

/// A preview provider for `ScheduleView`.
@MainActor
struct Schedule_Previews: PreviewProvider {
    /// The previews for the view.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The state for the preview.
    struct PreviewState {
        /// The mock data for the preview.
        var mockData: ScheduleMockData
    }
    
    /// The snapshots for the preview.
    @MainActor
    static var snapshots: PreviewSnapshots<PreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "ScheduleView - standard", state: PreviewState(mockData: ScheduleMockData()))
            ],
            configure: { state in
                ScheduleView<ScheduleMockData, ServerProfileMockData>(scheduleGetData: state.mockData)
                    .environment(ServerProfileMockData())
            }
        )
    }
}
#endif
