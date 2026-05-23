//
//  ServerProfileSetupView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.07.23.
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

struct ServerProfileSetupView<ViewModel>: View where ViewModel: ServerProfileDataProvider {
    @Environment(\.dismiss) var dismiss
    @Environment(ViewModel.self) var serverProfileData
    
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

@MainActor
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
                ServerProfileSetupView<ServerProfileMockData>()
                    .environment(\.managedObjectContext, state.serverProfileMockData.viewContext)
                    .environment(state.serverProfileMockData)
            }
        )
    }
    
    @MainActor
    struct ServerProfileSetupPreviewState {
        var serverProfileMockData = ServerProfileMockData()
    }
}
#endif
