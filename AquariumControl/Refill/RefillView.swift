//
//  RefillControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.08.23.
//

import PreviewSnapshots
import SwiftUI

struct RefillView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData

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
                    Button("Stop refill control") {
                        _ = RefillPostData(serverProfile: serverProfileData.serverProfileSelection, command: .Stop)
                    }
                    Button("Reset errors") {
                        _ = RefillPostData(serverProfile: serverProfileData.serverProfileSelection, command: .ResetErrors)
                    }
                }
            }
            .navigationTitle("Refill Control")
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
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
