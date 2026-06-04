//
//  ServerProfileSelectionMenuView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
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

/// A view that displays a menu for selecting and managing server profiles.
struct ServerProfileSelectionMenuView<ViewModel>: View where ViewModel: ServerProfileDataProvider {
    /// The data provider for server profiles.
    @Environment(ViewModel.self) var serverProfileData
    
    /// A Boolean value that indicates whether the setup sheet is presented.
    @State private var showSetupSheet = false
    
    /// The content and behavior of the view.
    var body: some View {
        NavigationStack {
            List {
                Section("Active Profile") {
                    if let selected = serverProfileData.serverProfileSelection {
                        Text(selected.name)
                            .foregroundColor(.blue)
                            .bold()
                    } else {
                        Text("None Selected").foregroundColor(.secondary)
                    }
                }
                
                Section("Available Controllers") {
                    ForEach(serverProfileData.allProfiles, id: \.id) { profile in
                        HStack {
                            // Tap to select
                            Button {
                                serverProfileData.serverProfileSelection = profile
                            } label: {
                                HStack {
                                    Text(profile.name)
                                        .foregroundColor(.primary)
                                    Spacer()
                                    if serverProfileData.serverProfileSelection?.id == profile.id {
                                        Image(systemName: "checkmark").foregroundColor(.blue)
                                    }
                                }
                            }
                            
                            // Edit button
                            NavigationLink(destination: ServerProfileEditView<ViewModel>(
                                serverProfile: profile,
                                isDefault: serverProfileData.isDefaultProfile(profile: profile)
                            )) {
                                EmptyView()
                            }
                            .frame(width: 30)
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

#if DEBUG
import PreviewSnapshots

/// Previews for `ServerProfileSelectionMenuView`.
@MainActor
struct ServerProfileSelectionMenu_Previews: PreviewProvider {

    /// The previews to be displayed.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for previewing.
    @MainActor
    static var snapshots: PreviewSnapshots<ServerProfileMockData> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "ServerProfileSelection - standard",
                    state: ServerProfileMockData()
                )
            ],
            configure: { state in
                ServerProfileSelectionMenuView<ServerProfileMockData>()
                    .environment(state)
            }
        )
    }
}
#endif
