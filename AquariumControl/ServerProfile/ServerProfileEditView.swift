//
//  ServerProfileEditView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.07.23.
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

struct ServerProfileEditView<ViewModel>: View where ViewModel: ServerProfileDataProvider {
    @Environment(\.dismiss) var dismiss
    @Environment(ViewModel.self) var serverProfileData
    
    // The profile being edited
    var serverProfile: ServerProfile
    
    @State private var profileName: String
    @State private var serverAddress: String
    @State private var portString: String
    @State private var userName: String
    @State private var passWord: String
    @State private var isDefault: Bool
    
    init(serverProfile: ServerProfile, isDefault: Bool) {
        self.serverProfile = serverProfile
        
        // Initialize state from profile
        _profileName = State(initialValue: serverProfile.profileName ?? "")
        _serverAddress = State(initialValue: serverProfile.serverAddress ?? "")
        _portString = State(initialValue: String(serverProfile.port))
        _userName = State(initialValue: serverProfile.userName ?? "")
        _passWord = State(initialValue: serverProfile.passWord ?? "")
        _isDefault = State(initialValue: isDefault)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Server Details") {
                    TextField("Profile name", text: $profileName)
                    TextField("Server address", text: $serverAddress)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                    TextField("Port", text: $portString)
                        .keyboardType(.numberPad)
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
                            serverProfile,
                            name: profileName,
                            address: serverAddress,
                            port: portString,
                            user: userName,
                            pass: passWord,
                            isDefault: isDefault
                        )
                        dismiss()
                    }
                    .disabled(profileName.isEmpty || serverAddress.isEmpty)
                    
                    Button("Delete Profile", role: .destructive) {
                        serverProfileData.deleteProfile(serverProfile)
                        // If we are in a navigation stack, this view will be popped automatically
                        // as the object is deleted from CoreData.
                    }
                }
            }
            .navigationTitle("Edit Profile")
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct ServerProfileEdit_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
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
                    .environment(\.managedObjectContext, state.serverProfileMockData.viewContext)
                    .environment(state.serverProfileMockData)
            }
        )
    }
    
        @MainActor
    struct ServerProfileEditPreviewState {
        var serverProfileMockData: ServerProfileMockData
        var serverProfilePreview: ServerProfile
        
        init() {
            let mockData = ServerProfileMockData()
            self.serverProfileMockData = mockData
            self.serverProfilePreview = ServerProfile(context: mockData.viewContext)
            
            // initialize the mock data
            serverProfilePreview.id = UUID()
            serverProfilePreview.profileName = "PreviewName"
            serverProfilePreview.userName = "PreviewUser"
            serverProfilePreview.passWord = "PreviewPassword"
            serverProfilePreview.serverAddress = "127.0.0.1"
            serverProfilePreview.port = 80
        }
    }
}
#endif
