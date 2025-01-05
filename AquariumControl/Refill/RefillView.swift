//
//  RefillControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.08.23.
//

import SwiftUI

struct RefillView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @State private var showStartAlertNotification = Bool(false)
    @State private var showStopAlertNotification = Bool(false)
    @State private var showResetAlertNotification = Bool(false)

    var body: some View {
        VStack {
            NavigationStack() {
                List() {
                    NavigationLink(destination: RefillHistoryView(refillHistoryGetData: RefillHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Day), scope: HistoryScope.Day)) {
                        Button("View refill events of last 24h") {}
                    }
                    NavigationLink(destination: RefillHistoryView(refillHistoryGetData: RefillHistoryGetData(serverProfile: serverProfileData.serverProfileSelection, scope: HistoryScope.Week), scope: HistoryScope.Week)) {
                        Button("View refill events of last 7 days") {}
                    }
                    Button("Start refill control") {
                        _ = RefillPostData(serverProfile: serverProfileData.serverProfileSelection, command: .Start)
                    }
                    .alert("Requested controller to start refill control", isPresented: $showStartAlertNotification) {
                        Button("OK", role: .cancel) { }
                    }
                    Button("Stop refill control") {
                        _ = RefillPostData(serverProfile: serverProfileData.serverProfileSelection, command: .Stop)
                    }
                    .alert("Requested controller to stop refill control", isPresented: $showStopAlertNotification) {
                        Button("OK", role: .cancel) { }
                    }
                    Button("Reset errors") {
                        _ = RefillPostData(serverProfile: serverProfileData.serverProfileSelection, command: .ResetErrors)
                    }
                    .alert("Requested controller to errors", isPresented: $showResetAlertNotification) {
                        Button("OK", role: .cancel) { }
                    }
                }
            }
            .navigationTitle("Refill Control")
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct Refill_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<RefillPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Refill - standard",
                    state: RefillPreviewState()
                )
            ],
            configure: { state in
                RefillView<ServerProfileMockData>().environmentObject(ServerProfileMockData())
            }
        )
    }
    
    struct RefillPreviewState {
        var dummy = Int(0)
    }
}
#endif
