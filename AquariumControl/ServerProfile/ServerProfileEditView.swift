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

struct ServerProfileEditView<ViewModel>: View where ViewModel: ServerProfileDataProvider {
    @Environment(\.dismiss) var dismiss
    @Environment(ViewModel.self) var serverProfileData
    
    var serverProfile: SharedAquariumControl.ControllerProfile
    
    @State private var profileName: String
    @State private var serverAddress: String
    @State private var portString: String
    @State private var userName: String
    @State private var passWord: String
    @State private var isDefault: Bool
    
    init(serverProfile: SharedAquariumControl.ControllerProfile, isDefault: Bool) {
        self.serverProfile = serverProfile
        
        _profileName = State(initialValue: serverProfile.name)
        _serverAddress = State(initialValue: serverProfile.address)
        _portString = State(initialValue: String(serverProfile.port))
        _userName = State(initialValue: serverProfile.user)
        _passWord = State(initialValue: serverProfile.password)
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
                    .disabled(profileName.isEmpty || serverAddress.isEmpty)
                    
                    Button("Delete Profile", role: .destructive) {
                        serverProfileData.deleteProfile(profile: serverProfile)
                        dismiss()
                    }
                }
            }
            .navigationTitle("Edit Profile")
        }
    }
}

#if DEBUG
import PreviewSnapshots

@MainActor
struct ServerProfileEdit_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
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
    
        @MainActor
    struct ServerProfileEditPreviewState {
        var serverProfileMockData = ServerProfileMockData()
        var serverProfilePreview: SharedAquariumControl.ControllerProfile
        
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
