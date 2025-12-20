//
//  ServerProfileSelectionMenuView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.06.23.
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
