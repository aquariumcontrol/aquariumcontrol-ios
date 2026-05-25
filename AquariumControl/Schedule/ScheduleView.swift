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

struct ScheduleView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: ScheduleDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var scheduleGetData: ViewModel
    
    // UI State
    @State private var isSaving = false
    @State private var activeAlert: ActiveAlert?
    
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

    init(scheduleGetData: ViewModel) {
        self.scheduleGetData = scheduleGetData
    }
    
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

extension ScheduleView {
    // Helper to create a binding for the provider's properties
    private func binding(for keyPath: ReferenceWritableKeyPath<ViewModel, ScheduleUiData>) -> Binding<ScheduleUiData> {
        Binding(
            get: { scheduleGetData[keyPath: keyPath] },
            set: { scheduleGetData[keyPath: keyPath] = $0 }
        )
    }
}

#if DEBUG
import PreviewSnapshots

@MainActor
struct Schedule_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    struct PreviewState {
        var mockData: ScheduleMockData
    }
    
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
