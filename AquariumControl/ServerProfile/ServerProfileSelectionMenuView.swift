//
//  ControllerSelection.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.06.23.
//

import SwiftUI
import CoreData

struct ServerProfileSelectionMenuView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @Environment(\.managedObjectContext) private var managedObjectContext
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @FetchRequest(sortDescriptors: []) var serverProfiles : FetchedResults<ServerProfile>
    
    var body: some View {
        VStack {
            Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
            NavigationStack() {
                List(selection: $serverProfileData.serverProfileSelection) {
                    Section("Available Controller") {
                        ForEach(serverProfiles) { serverProfile in
                            NavigationLink(destination: ServerProfileEditView<ViewModelServerProfileData>(serverProfile: serverProfile, useDefault: true).environmentObject(serverProfileData)) {
                                HStack {
                                    Button("\(serverProfile.profileName!)") {
                                        serverProfileData.serverProfileSelection = serverProfile
                                        print("ServerProfileSelectionMenu: Controller \(serverProfile.profileName!) selected")
                                    }
                                    if serverProfileData.isDefaultProfile(serverProfile: serverProfile) {
                                        Image(systemName: "star").frame(maxWidth: .infinity, alignment: .trailing)
                                    }
                                }
                            }
                        }
                    }
                    
                    Section("Setup") {
                        NavigationLink(destination: ServerProfileSetupView<ViewModelServerProfileData>()) {
                            Button("Setup new controller") {
                                serverProfileData.serverProfileSelection = nil
                                //print("ServerProfileSelectionMenu: New controller selected")
                            }
                        }
                    }
                }
            }
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct ServerProfileSelectionMenu_Previews: PreviewProvider {

    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<ServerProfileSelectionMenuPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "ServerProfileSelection - standard",
                    state: ServerProfileSelectionMenuPreviewState()
                )
            ],
            configure: { state in
                ServerProfileSelectionMenuView<ServerProfileMockData>()
                    .environment(\.managedObjectContext, state.context)
                    .environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    struct ServerProfileSelectionMenuPreviewState {
        var serverProfileMockData = ServerProfileMockData()
        //var context = ServerProfileMockData.managedObjectContext
        //var context = ServerProfileMockData.container.viewContext
        var context = NSManagedObjectContext(concurrencyType: .mainQueueConcurrencyType)
    }
}
#endif
