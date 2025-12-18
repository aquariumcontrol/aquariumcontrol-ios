//
//  ServerProfileEditView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.07.23.
//

import SwiftUI

struct ServerProfileEditView<ViewModel>: View where ViewModel: ServerProfileDataProvider {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var serverProfileData: ViewModel
    
    // The profile being edited
    @ObservedObject var serverProfile: ServerProfile
    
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

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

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
                ServerProfileEditView<ServerProfileMockData>(serverProfile: state.serverProfilePreview, useDefault: true).environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    struct ServerProfileEditPreviewState {
        var serverProfileMockData = ServerProfileMockData()
        var serverProfilePreview = ServerProfile(context: ServerProfileMockData.container.viewContext)
        // @todo: change ServerProfileData to ServerProfileMockData
        
        init() {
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
