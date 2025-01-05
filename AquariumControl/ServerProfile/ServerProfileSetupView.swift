//
//  ControllerSetup.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.07.23.
//

import SwiftUI

struct ServerProfileSetupView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @Environment(\.dismiss) var dismiss
    @Environment(\.managedObjectContext) var managedObjectContext
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @State private var profileName: String = ""
    @State private var serverAddress: String = ""
    @State private var portString: String = "80"
    @State private var userName: String = ""
    @State private var passWord: String = ""
    @State private var isDefault: Bool = false
    
    func addNewServerProfile(profileName: String, serverAddress: String, portString: String, userName: String, passWord: String, isDefault: Bool) {
        let newServerProfile = ServerProfile(context: managedObjectContext)
        newServerProfile.id = UUID()
        newServerProfile.profileName = profileName
        newServerProfile.serverAddress = serverAddress
        newServerProfile.port = Int32(portString) ?? 80
        newServerProfile.userName = userName
        newServerProfile.passWord = passWord
        try? managedObjectContext.save()
        if (isDefault) {
            serverProfileData.setDefaultServerProfileUUID(defaultServerProfileUUID: newServerProfile.id)
        }
    }
    
    var body: some View {
        VStack {
            Text("Create a new server profile").font(.largeTitle)
            HStack {
                Text("Profile name:").font(.caption)
                TextField("Type profile name", text: $profileName)
                    //.autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
            }
            HStack {
                Text("Server address:").font(.caption)
                TextField("Type server address", text: $serverAddress)
                    //.autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
            }
            HStack {
                Text("Port number:").font(.caption)
                TextField("Type port number", text: $portString)
                    .disableAutocorrection(true)
                    .border(.secondary)
            }
            HStack {
                Text("User name:").font(.caption)
                TextField("Type user name", text: $userName)
                    //.autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
            }
            HStack {
                Text("Password:").font(.caption)
                SecureField("Type password", text: $passWord)
                    //.autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
            }
            Toggle("Make this profile the default profile", isOn: $isDefault)

            Button("Create new controller profile") {
                addNewServerProfile(profileName: profileName, serverAddress: serverAddress, portString: portString, userName: userName, passWord: passWord, isDefault: isDefault)
                print("\(String(describing: self)): New server profile created")
                dismiss()
            }
            .buttonStyle(.bordered)

        }
        .padding()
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
