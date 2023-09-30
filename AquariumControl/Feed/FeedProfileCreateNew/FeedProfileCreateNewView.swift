//
//  FeedProfileCreateNew.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
//

import SwiftUI

struct FeedProfileCreateNewView: View {
    @State private var newProfileName: String = ""
    @State private var profileNameIsInvalid = true
    private var serverProfile: ServerProfile?
    private var feedProfileGetData: FeedProfileGetData
    @Environment(\.dismiss) var dismiss

    init(serverProfile: ServerProfile?, feedProfileGetData: FeedProfileGetData) {
        self.serverProfile = serverProfile
        self.feedProfileGetData = feedProfileGetData
    }

    var body: some View {
        VStack {
            Text("Create a new feed profile").font(.largeTitle)
            TextField("Enter new profile name here", text: $newProfileName)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
                .border(.secondary)
                .onChange(of: newProfileName) {
                    newProfileNameNow in
                    profileNameIsInvalid = FeedProfilePostNewName.checkNameIsInvalid(newName: newProfileNameNow)
                }
            Text("Feed profile name shall be one word without special characters.")
                .font(.caption)
            Button("Create") {
                _ = FeedProfilePostNewName(serverProfile: serverProfile, newName: newProfileName, feedProfileGetData: feedProfileGetData)
                dismiss()
            }
            .buttonStyle(.bordered)
            .disabled(profileNameIsInvalid)
        }.padding()
    }
}

struct FeedProfileCreateNewContainer: View {
    @State var serverProfilePreview = ServerProfile()
    
    var body: some View {
        FeedProfileCreateNewView(serverProfile: serverProfilePreview, feedProfileGetData: FeedProfileGetData(serverProfile: serverProfilePreview))
    }
}

struct FeedProfileCreateNew_Previews: PreviewProvider {
    static var previews: some View {
        FeedProfileCreateNewContainer()
    }
}
