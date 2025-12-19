//
//  Schedule.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.09.23.
//

import SwiftUI

struct ScheduleView<ViewModel>: View where ViewModel: ScheduleDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var scheduleGetData: ViewModel
    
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
        VStack(spacing: 15) {
            Text("Schedule")
                .font(.headline)
            Text("Time limitation for device actuation")
                .font(.caption)
                .foregroundColor(.secondary)
            
            if scheduleGetData.scheduleData.isEmpty {
                Text("Loading or No Data...")
                    .foregroundColor(.secondary)
                    .padding()
            } else {
                ScrollView {
                    VStack(spacing: 20) {
                        // Balling
                        ScheduleItemView(title: "Balling mineral dosing", data: $scheduleGetData.scheduleBalling)
                        
                        // Refill
                        ScheduleItemView(title: "Refill control", data: $scheduleGetData.scheduleRefill)
                        
                        // Ventilation
                        ScheduleItemView(title: "Ventilation control", data: $scheduleGetData.scheduleVentilation)
                        
                        // Heating
                        ScheduleItemView(title: "Heating control", data: $scheduleGetData.scheduleHeating)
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
    
    private func updateSchedule() {
        isSaving = true
        Task {
            do {
                try await ScheduleService.updateSchedule(
                    serverProfile: serverProfileData.serverProfileSelection,
                    balling: scheduleGetData.scheduleBalling,
                    refill: scheduleGetData.scheduleRefill,
                    ventilation: scheduleGetData.scheduleVentilation,
                    heating: scheduleGetData.scheduleHeating
                )
                activeAlert = .success
                // Refresh to confirm changes
                await scheduleGetData.loadData()
            } catch {
                activeAlert = .error(error.localizedDescription)
            }
            isSaving = false
        }
    }
}



#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct Schedule_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<ScheduleMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "ScheduleView - standard", state: ScheduleMockData())
            ],
            configure: { state in
                ScheduleView(scheduleGetData: state)
            }
        )
    }
}
#endif
