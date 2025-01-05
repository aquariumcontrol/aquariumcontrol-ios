//
//  ServerProfileEdit.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.07.23.
//

import SwiftUI

struct ServerProfileEditView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @Environment(\.dismiss) var dismiss
    @Environment(\.managedObjectContext) var managedObjectContext
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @State private var profileName: String = ""
    @State private var serverAddress: String = ""
    @State private var portString: String = "80"
    @State private var userName: String = ""
    @State private var passWord: String = ""
    @State private var isDefault: Bool = false
    private var serverProfile: ServerProfile
    private var useDefault: Bool = false
    
    func updateServerProfile(profileName: String, serverAddress: String, userName: String, passWord: String, isDefault: Bool) {
        serverProfile.profileName = self.profileName
        serverProfile.userName = self.userName
        serverProfile.serverAddress = self.serverAddress
        serverProfile.port = Int32(self.portString) ?? 80
        serverProfile.passWord = self.passWord
        try? managedObjectContext.save()
        if (isDefault) {
            serverProfileData.setDefaultServerProfileUUID(defaultServerProfileUUID: serverProfile.id)
        }
    }
    
    init(serverProfile: ServerProfile, useDefault: Bool) {
        self.serverProfile = serverProfile
    }
    
    var body: some View {
        VStack {
            Text("Edit server profile").font(.largeTitle)
            HStack {
                Text("Profile name:").font(.caption)
                TextField("Type profile name", text: $profileName)
                    //.autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
                    .onAppear() {
                        profileName = serverProfile.profileName ?? "name not avail."
                    }
            }
            HStack {
                Text("Server address:").font(.caption)
                TextField("Type server address", text: $serverAddress)
                    //.autocapitalization(.none)
                    .border(.secondary)
                    .onAppear() {
                        serverAddress = serverProfile.serverAddress ?? "addr. not avail."
                    }
            }
            HStack {
                Text("Port:").font(.caption)
                TextField("Type port number", text: $portString)
                    //.autocapitalization(.none)
                    .border(.secondary)
                    .onAppear() {
                        portString = "\(serverProfile.port)"
                    }
            }

            HStack {
                Text("User name:").font(.caption)
                TextField("Type user name", text: $userName)
                    //.autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
                    .onAppear() {
                        self.userName = serverProfile.userName ?? "user not avail."
                    }
            }
            HStack {
                Text("Password:").font(.caption)
                SecureField("Type password", text: $passWord)
                    //.autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
                    .onAppear() {
                        self.passWord = serverProfile.passWord ?? "pwd not avail."
                    }
            }
            Toggle("Make this profile the default profile", isOn: $isDefault)
                .onAppear() {
                    isDefault = serverProfileData.isDefaultProfile(serverProfile: serverProfile)
                }
            Button("Update controller profile") {
                updateServerProfile(profileName: profileName, serverAddress: serverAddress, userName: userName, passWord: passWord, isDefault: isDefault)
                dismiss()
            }
            .buttonStyle(.bordered)

            Button("Delete controller profile") {
                managedObjectContext.delete(serverProfile)
                try? managedObjectContext.save()
                dismiss()
            }
            .buttonStyle(.bordered)

            Button("Select controller profile") {
                serverProfileData.serverProfileSelection = serverProfile
                dismiss()
            }
            .buttonStyle(.bordered)
        }
        .padding()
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
