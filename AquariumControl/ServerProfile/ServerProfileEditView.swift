//
//  ServerProfileEditView.swift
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

/// A view that allows editing an existing server profile.
struct ServerProfileEditView<ViewModel>: View where ViewModel: ServerProfileDataProvider {
    /// Dismisses the view.
    @Environment(\.dismiss) var dismiss
    
    /// The data provider for server profiles.
    @Environment(ViewModel.self) var serverProfileData
    
    /// The server profile being edited.
    var serverProfile: SharedAquariumControl.ControllerProfile
    
    /// The name of the profile.
    @State private var profileName: String
    
    /// The server address.
    @State private var serverAddress: String
    
    /// The server port as a string.
    @State private var portString: String
    
    /// The username for authentication.
    @State private var userName: String
    
    /// The password for authentication.
    @State private var passWord: String
    
    /// A Boolean value indicating if this should be the default profile.
    @State private var isDefault: Bool
    
    /// Initializes a new instance of `ServerProfileEditView`.
    /// - Parameters:
    ///   - serverProfile: The server profile to edit.
    ///   - isDefault: A Boolean value indicating if this is currently the default profile.
    init(serverProfile: SharedAquariumControl.ControllerProfile, isDefault: Bool) {
        self.serverProfile = serverProfile
        
        _profileName = State(initialValue: serverProfile.name)
        _serverAddress = State(initialValue: serverProfile.address)
        _portString = State(initialValue: String(serverProfile.port))
        _userName = State(initialValue: serverProfile.user)
        _passWord = State(initialValue: serverProfile.password)
        _isDefault = State(initialValue: isDefault)
    }
    
    /// The content and behavior of the view.
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack {
                        TextField("Profile name", text: $profileName)
                            .onChange(of: profileName) { oldValue, newValue in
                                if newValue.count > ServerProfileValidation.maxProfileNameLength
                                    && newValue.count > oldValue.count {
                                    profileName = ServerProfileValidation.clampedProfileName(newValue)
                                }
                            }
                        Text("\(profileName.count)/\(ServerProfileValidation.maxProfileNameLength)")
                            .font(.caption)
                            .monospacedDigit()
                            .foregroundStyle(
                                profileName.count > ServerProfileValidation.maxProfileNameLength
                                    ? .red
                                    : (profileName.count == ServerProfileValidation.maxProfileNameLength ? .orange : .secondary)
                            )
                    }
                    .alignmentGuide(.listRowSeparatorLeading) { dimensions in
                        dimensions[.leading]
                    }
                    TextField("Server address", text: $serverAddress)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                    TextField("Port", text: $portString)
                        .keyboardType(.numberPad)
                } header: {
                    Text("Server Details")
                } footer: {
                    Text("Profile names are limited to \(ServerProfileValidation.maxProfileNameLength) characters.")
                }
                
                Section("Credentials") {
                    TextField("User name", text: $userName)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                    SecureField("Password", text: $passWord)
                }
                
                Section {
                    Toggle("Set as Default", isOn: $isDefault)
                }
                
                Section {
                    Button("Update Profile") {
                        serverProfileData.updateProfile(
                            profile: serverProfile,
                            name: profileName,
                            address: serverAddress,
                            port: Int32(portString) ?? 80,
                            user: userName,
                            pass: passWord,
                            isDefault: isDefault
                        )
                        dismiss()
                    }
                    .disabled(
                        !ServerProfileValidation.isValidProfileName(profileName)
                            || serverAddress.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
                    )
                    
                    Button("Delete Profile", role: .destructive) {
                        serverProfileData.deleteProfile(profile: serverProfile)
                        dismiss()
                    }
                }
            }
            .navigationTitle("Edit Profile")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}

#if DEBUG
import PreviewSnapshots

/// Previews for `ServerProfileEditView`.
@MainActor
struct ServerProfileEdit_Previews: PreviewProvider {
    /// The previews to be displayed.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for previewing.
    @MainActor
    static var snapshots: PreviewSnapshots<ServerProfileEditPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "ServerProfileEdit - standard",
                    state: ServerProfileEditPreviewState()
                )
            ],
            configure: { state in
                ServerProfileEditView<ServerProfileMockData>(serverProfile: state.serverProfilePreview, isDefault: true)
                    .environment(state.serverProfileMockData)
            }
        )
    }
    
    /// The state used for previews.
    @MainActor
    struct ServerProfileEditPreviewState {
        /// The mock data provider for server profiles.
        var serverProfileMockData = ServerProfileMockData()
        
        /// The server profile used for the preview.
        var serverProfilePreview: SharedAquariumControl.ControllerProfile
        
        /// Initializes a new instance of `ServerProfileEditPreviewState`.
        init() {
            self.serverProfilePreview = SharedAquariumControl.ControllerProfile(
                id: 1,
                name: "PreviewName",
                address: "127.0.0.1",
                port: 80,
                user: "PreviewUser",
                password: "PreviewPassword"
            )
        }
    }
}
#endif
