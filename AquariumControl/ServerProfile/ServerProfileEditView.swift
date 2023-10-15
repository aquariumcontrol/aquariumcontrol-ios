//
//  ServerProfileEdit.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.07.23.
//

import SwiftUI

struct ServerProfileEditView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.managedObjectContext) var managedObjectContext
    @EnvironmentObject var serverProfileData: ServerProfileData
    @State private var profileName: String = ""
    @State private var serverAddress: String = ""
    @State private var userName: String = ""
    @State private var passWord: String = ""
    @State private var isDefault: Bool = false
    private var serverProfile: ServerProfile
    private var useDefault: Bool = false
    
    func updateServerProfile(profileName: String, serverAddress: String, userName: String, passWord: String, isDefault: Bool) {
        serverProfile.profileName = self.profileName
        serverProfile.userName = self.userName
        serverProfile.serverAddress = self.serverAddress
        serverProfile.passWord = self.passWord
        try? managedObjectContext.save()
        if (isDefault) {
            //print("Setting default server profile id=\(serverProfile.id?.uuidString ?? "not available")")
            serverProfileData.setDefaultServerProfileUUID(defaultServerProfileUUID: serverProfile.id)
        }
    }
    
    init(serverProfile: ServerProfile, useDefault: Bool) {
        print("ServerProfileEditView")
        self.serverProfile = serverProfile
    }
    
    var body: some View {
        VStack {
            Text("Edit server profile").font(.largeTitle)
            HStack {
                Text("Profile name:").font(.caption)
                TextField("Type profile name", text: $profileName)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
                    .onAppear() {
                        profileName = serverProfile.profileName!
                    }
            }
            HStack {
                Text("Server address:").font(.caption)
                TextField("Type server address", text: $serverAddress)
                    .autocapitalization(.none)
                    .border(.secondary)
                    .onAppear() {
                        serverAddress = serverProfile.serverAddress!
                    }
            }
            HStack {
                Text("User name:").font(.caption)
                TextField("Type user name", text: $userName)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
                    .onAppear() {
                        self.userName = serverProfile.userName!
                    }
            }
            HStack {
                Text("Password:").font(.caption)
                SecureField("Type password", text: $passWord)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
                    .border(.secondary)
                    .onAppear() {
                        self.passWord = serverProfile.passWord!
                    }
            }
            Toggle("Make this profile the default profile", isOn: $isDefault)
                .onAppear() {
                    isDefault = serverProfileData.isDefaultProfile(serverProfile: serverProfile)
                }
            Button("Update controller profile") {
                updateServerProfile(profileName: profileName, serverAddress: serverAddress, userName: userName, passWord: passWord, isDefault: isDefault)
                //print("ServerProfileEdit: Server profile updated isDefault=\(isDefault ? "true" : "false")")
                dismiss()
            }
            .buttonStyle(.bordered)

            Button("Delete controller profile") {
                // print("\(String(describing: self)): Server profile deleted")
                managedObjectContext.delete(serverProfile)
                try? managedObjectContext.save()
                dismiss()
            }
            .buttonStyle(.bordered)

            Button("Select controller profile") {
                serverProfileData.serverProfileSelection = serverProfile
                // print("\(String(describing: self)): Server profile selected")
                dismiss()
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

struct ServerProfileEditContainer: View {
    @StateObject var serverProfileDataPreview = ServerProfileData()
    @Environment(\.managedObjectContext) static var managedObjectContext
    @State var serverProfilePreview = ServerProfile(context: managedObjectContext)

    var body: some View {
        let _ = print("ServerProfileEditContainer")
        ServerProfileEditView(serverProfile: serverProfilePreview, useDefault: false).environmentObject(serverProfileDataPreview)
    }
}

 struct ServerProfileEdit_Previews: PreviewProvider {
 
    static var previews: some View {
        let _ = print("ServerProfileEdit_Preview")
        ServerProfileEditContainer()
    }
 }
