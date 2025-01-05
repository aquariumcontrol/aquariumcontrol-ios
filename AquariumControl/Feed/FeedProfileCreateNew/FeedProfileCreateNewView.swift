//
//  FeedProfileCreateNew.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
//

import SwiftUI

struct FeedProfileCreateNewView<ViewModelFeedProfileData, ViewModelServerProfileData>: View where ViewModelFeedProfileData: FeedProfileDataProvider, ViewModelServerProfileData: ServerProfileDataProvider {
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @State private var newProfileName: String = ""
    @State private var profileNameIsInvalid = true
    private var feedProfileGetData: ViewModelFeedProfileData?
    @Environment(\.dismiss) var dismiss

    init(feedProfileGetData: ViewModelFeedProfileData?) {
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
                if (serverProfileData.serverProfileSelection != nil) && (feedProfileGetData != nil) {
                    _ = FeedProfilePostNewName(
                            serverProfile: serverProfileData.serverProfileSelection,
                            newName: newProfileName,
                            feedProfileGetData: feedProfileGetData! as! FeedProfileGetData)
                }
                dismiss()
            }
            .buttonStyle(.bordered)
            .disabled(profileNameIsInvalid)
        }.padding()
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct FeedProfileCreateNew_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedProfilesMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedProfileCreateNew - standard", state: FeedProfilesMockData())
            ],
            configure: { state in
                FeedProfileCreateNewView<FeedProfilesMockData, ServerProfileMockData>(feedProfileGetData: state)
            }
        )
    }
}
#endif
