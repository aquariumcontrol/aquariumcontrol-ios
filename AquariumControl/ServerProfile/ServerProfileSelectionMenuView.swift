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

/// Wrapper identifying a profile currently presented in the edit sheet.
private struct EditableServerProfile: Identifiable {
    let profile: SharedAquariumControl.ControllerProfile
    var id: Int64 { profile.id }
}

/// A view that displays a menu for selecting and managing server profiles.
// [impl->SW_REQ__ios__ui_server_profile_management]
struct ServerProfileSelectionMenuView<ViewModel>: View where ViewModel: ServerProfileDataProvider {
    /// The data provider for server profiles.
    @Environment(ViewModel.self) var serverProfileData
    
    /// A Boolean value that indicates whether the setup sheet is presented.
    @State private var showSetupSheet = false

    /// The profile currently open in the edit sheet, if any.
    @State private var profileToEdit: EditableServerProfile?
    
    /// The content and behavior of the view.
    var body: some View {
        NavigationStack {
            List {
                Section("Active Profile") {
                    if let selected = serverProfileData.serverProfileSelection {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(selected.name)
                                .foregroundStyle(Color.accentColor)
                                .fontWeight(.semibold)
                            Text("\(selected.address):\(String(selected.port))")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    } else {
                        Text("None Selected")
                            .foregroundStyle(.secondary)
                    }
                }
                
                Section("Available Controllers") {
                    ForEach(serverProfileData.allProfiles, id: \.id) { profile in
                        let isSelected = serverProfileData.serverProfileSelection?.id == profile.id
                        let isDefault = serverProfileData.isDefaultProfile(profile: profile)

                        HStack(spacing: 10) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(profile.name)
                                    .font(.body.weight(isSelected ? .semibold : .regular))
                                    .foregroundStyle(.primary)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.85)

                                HStack(spacing: 4) {
                                    Text("\(profile.address):\(String(profile.port))")
                                        .lineLimit(1)
                                        .truncationMode(.middle)
                                    if isDefault {
                                        Text("· Default")
                                            .fontWeight(.medium)
                                    }
                                }
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            }

                            Spacer(minLength: 8)

                            HStack(spacing: 8) {
                                if isSelected {
                                    HStack(spacing: 4) {
                                        Image(systemName: "checkmark.circle.fill")
                                        Text("Active")
                                    }
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(.white)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(
                                        Capsule()
                                            .fill(Color.accentColor)
                                    )
                                    .accessibilityElement(children: .combine)
                                    .accessibilityLabel("\(profile.name) is active")
                                } else {
                                    Button {
                                        serverProfileData.serverProfileSelection = profile
                                    } label: {
                                        Text("Select")
                                            .font(.caption.weight(.semibold))
                                            .foregroundStyle(Color.accentColor)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 6)
                                            .background(
                                                Capsule()
                                                    .fill(Color.accentColor.opacity(0.14))
                                            )
                                    }
                                    .buttonStyle(.borderless)
                                    .accessibilityLabel("Select \(profile.name)")
                                }

                                Button {
                                    profileToEdit = EditableServerProfile(profile: profile)
                                } label: {
                                    Image(systemName: "pencil")
                                        .font(.system(size: 13, weight: .semibold))
                                        .foregroundStyle(.secondary)
                                        .frame(width: 30, height: 30)
                                        .background(
                                            Circle()
                                                .fill(Color(UIColor.tertiarySystemFill))
                                        )
                                }
                                .buttonStyle(.borderless)
                                .accessibilityLabel("Edit \(profile.name)")
                            }
                        }
                        .padding(.vertical, 2)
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
            .sheet(item: $profileToEdit) { editable in
                ServerProfileEditView<ViewModel>(
                    serverProfile: editable.profile,
                    isDefault: serverProfileData.isDefaultProfile(profile: editable.profile)
                )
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
