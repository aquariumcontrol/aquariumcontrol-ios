//
//  ServerProfileSelectionMenuView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.06.23.
//

import SwiftUI
import CoreData

struct ServerProfileSelectionMenuView<ViewModel>: View where ViewModel: ServerProfileDataProvider {
    @EnvironmentObject var serverProfileData: ViewModel
    
    // Fetch directly from Core Data to list available profiles
    @FetchRequest(
        entity: ServerProfile.entity(),
        sortDescriptors: [NSSortDescriptor(keyPath: \ServerProfile.profileName, ascending: true)]
    ) var serverProfiles: FetchedResults<ServerProfile>
    
    @State private var showSetupSheet = false
    
    var body: some View {
        NavigationStack {
            List {
                Section("Active Profile") {
                    if let selected = serverProfileData.serverProfileSelection {
                        Text(selected.profileName ?? "Unknown")
                            .foregroundColor(.blue)
                            .bold()
                    } else {
                        Text("None Selected").foregroundColor(.secondary)
                    }
                }
                
                Section("Available Controllers") {
                    ForEach(serverProfiles) { profile in
                        HStack {
                            // Tap to select
                            Button {
                                serverProfileData.serverProfileSelection = profile
                            } label: {
                                HStack {
                                    Text(profile.profileName ?? "Unknown")
                                        .foregroundColor(.primary)
                                    Spacer()
                                    if serverProfileData.serverProfileSelection == profile {
                                        Image(systemName: "checkmark").foregroundColor(.blue)
                                    }
                                }
                            }
                            
                            // Edit button
                            NavigationLink(destination: ServerProfileEditView<ViewModel>(
                                serverProfile: profile,
                                isDefault: serverProfileData.isDefaultProfile(serverProfile: profile)
                            )) {
                                EmptyView()
                            }
                            .frame(width: 30) // Small touch area for the chevron/edit logic
                        }
                    }
                }
            }
            .navigationTitle("Profiles")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showSetupSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showSetupSheet) {
                ServerProfileSetupView<ViewModel>()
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
