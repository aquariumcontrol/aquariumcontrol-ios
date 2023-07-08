//
//  ControllerSetup.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.07.23.
//

import SwiftUI

struct ControllerSetup: View {
    @Environment(\.dismiss) var dismiss
    @State private var profileName : String = ""
    @State private var serverAddress : String = ""
    @State private var userName : String = ""
    @State private var passWord : String = ""
    @State private var showGreeting : Bool = true

    var body: some View {
        VStack {
            Text("Edit the server profile").font(.largeTitle)
            HStack {
                Text("Profile name:").font(.caption)
                TextField("Type profile name", text: $profileName)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .border(.secondary)
            }
            HStack {
                Text("Server address:").font(.caption)
                TextField("Type server address", text: $serverAddress)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .border(.secondary)
            }
            HStack {
                Text("User name:").font(.caption)
                TextField("Type user name", text: $serverAddress)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .border(.secondary)
            }
            HStack {
                Text("Password:").font(.caption)
                SecureField("Type password", text: $serverAddress)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .border(.secondary)
            }
            Toggle("Make this profile the default profile", isOn: $showGreeting)
            Button("Create new controller profile") {
                print("New controller profile created")
                dismiss()
            }
            
        }
        .padding()
    }
}


struct ControllerSetup_Previews: PreviewProvider {
    static var previews: some View {
        ControllerSetup()
    }
}
