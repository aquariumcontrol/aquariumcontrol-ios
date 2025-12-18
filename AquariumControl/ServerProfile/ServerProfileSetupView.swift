//
//  ServerProfileSetupView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.07.23.
//

import SwiftUI

struct ServerProfileSetupView<ViewModel>: View where ViewModel: ServerProfileDataProvider {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var serverProfileData: ViewModel
    
    @State private var profileName = ""
    @State private var serverAddress = ""
    @State private var portString = "80"
    @State private var userName = ""
    @State private var passWord = ""
    @State private var isDefault = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Server Details") {
                    TextField("Profile name", text: $profileName)
                    TextField("Server address (IP or hostname)", text: $serverAddress)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                    TextField("Port (Default 80)", text: $portString)
                        .keyboardType(.numberPad)
                }
                
                Section("Credentials") {
                    TextField("User name", text: $userName)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                    SecureField("Password", text: $passWord)
                }
                
                Section {
                    Toggle("Make default profile", isOn: $isDefault)
                }
            }
            .navigationTitle("New Profile")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        serverProfileData.addProfile(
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
                }
            }
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct ServerProfileSetup_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<ServerProfileSetupPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "ServerProfileSetup - standard",
                    state: ServerProfileSetupPreviewState()
                )
            ],
            configure: { state in
                ServerProfileSetupView<ServerProfileMockData>().environmentObject(ServerProfileMockData())
            }
        )
    }
    
    struct ServerProfileSetupPreviewState {
        var dummy = Int(0)
    }
}
#endif
