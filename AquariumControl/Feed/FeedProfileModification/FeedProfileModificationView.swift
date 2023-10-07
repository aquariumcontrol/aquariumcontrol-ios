//
//  FeedProfileDisplay.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import SwiftUI

struct FeedProfileModificationView: View {
    @State private var showExecutionAlertNotification = Bool(false)
    @EnvironmentObject var serverProfileData: ServerProfileData
    @Environment(\.dismiss) var dismiss
    @StateObject var displayData: FeedProfileDisplayData
    @ObservedObject var feedProfileDataContainer: FeedProfileDataContainer
    private var feedProfileGetData: any FeedProfileDataProvider
    private var profileIdx: Int
    private var feedProfile: any FeedProfileProvider
    
    init(profileIdx: Int, feedProfileGetData: any FeedProfileDataProvider) {
        self.profileIdx = profileIdx
        self.feedProfileDataContainer = feedProfileGetData.feedProfileDataContainer
        self.feedProfileGetData = feedProfileGetData
        self.feedProfile = feedProfileGetData.feedProfileDataContainer.feedProfileData[profileIdx]
        let displayData = FeedProfileDisplayData(feedProfile: self.feedProfile)
        self._displayData = StateObject(wrappedValue: displayData)
    }

    var body: some View {
        ScrollView(.vertical) {
            FeedProfileChartView(displayData: displayData)
            if (serverProfileData.serverProfileSelection != nil) {
                Button("Update feed profile") {
                    if feedProfile is FeedProfile {
                        // execute only if not in preview
                        _ = FeedProfilePostData(serverProfile: serverProfileData.serverProfileSelection, feedProfile: feedProfile as! FeedProfile)
                    }
                    showExecutionAlertNotification = true
                }
                .buttonStyle(.bordered)
                .alert("Sent update request to controller", isPresented: $showExecutionAlertNotification) {
                    Button("OK", role: .cancel) { }
                }
            }
            if feedProfile is FeedProfile {
                FeedProfileModificationElementsView<FeedProfile>(feedProfile: feedProfile as! FeedProfile, feedProfileDisplayData: displayData)
            }
            if feedProfile is FeedProfileMockData {
                FeedProfileModificationElementsView<FeedProfileMockData>(feedProfile: feedProfile as! FeedProfileMockData, feedProfileDisplayData: displayData)
            }
            if (serverProfileData.serverProfileSelection != nil) {
                Button("Execute feed profile") {
                    if feedProfile is FeedProfile {
                        _ = FeedProfilePostExecute(serverProfile: serverProfileData.serverProfileSelection, profileIdToBeExecuted: feedProfile.profileId)
                    }
                    showExecutionAlertNotification = true
                }
                .buttonStyle(.bordered)
                .alert("Sent execution request to controller", isPresented: $showExecutionAlertNotification) {
                    Button("OK", role: .cancel) { }
                }
                Button("Delete feed profile") {
                    if feedProfile is FeedProfile {
                        _ = FeedProfilePostRemove(serverProfile: serverProfileData.serverProfileSelection, nameToBeRemoved: feedProfile.profileName, feedProfileGetData: feedProfileGetData as! FeedProfileGetData)
                    }
                    dismiss()
                }
                .buttonStyle(.bordered)
            }
        }
    }
}

struct FeedProfileDisplay_Previews: PreviewProvider {
    static var previews: some View {
        FeedProfileModificationView(profileIdx: 0, feedProfileGetData: FeedProfilesMockData())
    }
}
