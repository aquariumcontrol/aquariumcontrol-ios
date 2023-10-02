//
//  FeedProfileDisplay.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import SwiftUI

struct FeedProfileModificationView<ViewModel>: View where ViewModel: FeedProfileProvider {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var feedProfile: ViewModel
    private var feedProfileGetData: FeedProfileGetData?
    private var serverProfile: ServerProfile?
    @StateObject var displayData: FeedProfileDisplayData
    @State private var showExecutionAlertNotification = Bool(false)
    
    init(feedProfile: ViewModel, serverProfile: ServerProfile?, feedProfileGetData: FeedProfileGetData?) {
        self.feedProfile = feedProfile
        self.serverProfile = serverProfile
        self.feedProfileGetData = feedProfileGetData
        self._displayData = StateObject(wrappedValue: FeedProfileDisplayData(feedProfile: feedProfile))
    }

    var body: some View {
        ScrollView(.vertical) {
            FeedProfileChartView(displayData: displayData)
            if (serverProfile != nil) {
                Button("Update feed profile") {
                    if feedProfile is FeedProfile {
                        // execute only if not in preview
                        _ = FeedProfilePostData(serverProfile: serverProfile, feedProfile: feedProfile as! FeedProfile)
                    }
                }
                .buttonStyle(.bordered)
            }
            FeedProfileModificationElementsView(feedProfile: feedProfile, feedProfileDisplayData: displayData)
            if (serverProfile != nil) && (feedProfileGetData != nil) {
                Button("Execute feed profile") {
                    _ = FeedProfilePostExecute(serverProfile: serverProfile, profileIdToBeExecuted: feedProfile.profileId)
                    showExecutionAlertNotification = true
                }
                .buttonStyle(.bordered)
                .alert("Sent execution request to controller", isPresented: $showExecutionAlertNotification) {
                    Button("OK", role: .cancel) { }
                }
                Button("Delete feed profile") {
                    _ = FeedProfilePostRemove(serverProfile: serverProfile, nameToBeRemoved: feedProfile.profileName, feedProfileGetData: feedProfileGetData!)
                    dismiss()
                }
                .buttonStyle(.bordered)
            }
        }
    }
}

struct FeedProfileDisplay_Previews: PreviewProvider {
    static var previews: some View {
        /*
        let feedProfile = FeedProfile(feedStringProfile: FeedStringProfile(ProfileID: "99", ProfileName: "Preview", Pause01Duration: "1", Pause01Skimmer: FeedDevLabel.On.rawValue, Pause01MPmp1: FeedDevLabel.Off.rawValue, Pause01MPmp2: FeedDevLabel.Off.rawValue, Pause01APmp1: FeedDevLabel.Off.rawValue, Pause01APmp2: FeedDevLabel.Off.rawValue, Feed01Duration: FeedDevLabel.Off.rawValue, Feed01Skimmer: FeedDevLabel.Off.rawValue, Feed01MPmp1: FeedDevLabel.Off.rawValue, Feed01MPmp2: FeedDevLabel.Off.rawValue, Feed01APmp1: FeedDevLabel.Off.rawValue, Feed01APmp2: FeedDevLabel.Off.rawValue, Pause02Duration: FeedDevLabel.Off.rawValue, Pause02Skimmer: FeedDevLabel.Off.rawValue, Pause02MPmp1: FeedDevLabel.Off.rawValue, Pause02MPmp2: FeedDevLabel.Off.rawValue, Pause02APmp1: FeedDevLabel.Off.rawValue, Pause02APmp2: FeedDevLabel.Off.rawValue, Feed02Duration: FeedDevLabel.Off.rawValue, Feed02Skimmer: FeedDevLabel.Off.rawValue, Feed02MPmp1: FeedDevLabel.Off.rawValue, Feed02MPmp2: FeedDevLabel.Off.rawValue, Feed02APmp1: FeedDevLabel.Off.rawValue, Feed02APmp2: FeedDevLabel.Off.rawValue, Pause03Duration: FeedDevLabel.Off.rawValue, Pause03Skimmer: FeedDevLabel.Off.rawValue, Pause03MPmp1: FeedDevLabel.Off.rawValue, Pause03MPmp2: FeedDevLabel.Off.rawValue, Pause03APmp1: FeedDevLabel.Off.rawValue, Pause03APmp2: FeedDevLabel.Off.rawValue, Feed03Duration: FeedDevLabel.Off.rawValue, Feed03Skimmer: FeedDevLabel.Off.rawValue, Feed03MPmp1: FeedDevLabel.Off.rawValue, Feed03MPmp2: FeedDevLabel.Off.rawValue, Feed03APmp1: FeedDevLabel.Off.rawValue, Feed03APmp2: FeedDevLabel.Off.rawValue, Pause04Duration: FeedDevLabel.Off.rawValue, Pause04Skimmer: FeedDevLabel.Off.rawValue, Pause04MPmp1: FeedDevLabel.Off.rawValue, Pause04MPmp2: FeedDevLabel.Off.rawValue, Pause04APmp1: FeedDevLabel.Off.rawValue, Pause04APmp2: FeedDevLabel.Off.rawValue, Feed04Duration: FeedDevLabel.Off.rawValue, Feed04Skimmer: FeedDevLabel.Off.rawValue, Feed04MPmp1: FeedDevLabel.Off.rawValue, Feed04MPmp2: FeedDevLabel.Off.rawValue, Feed04APmp1: FeedDevLabel.Off.rawValue, Feed04APmp2: FeedDevLabel.Off.rawValue, Pause05Duration: FeedDevLabel.Off.rawValue, Pause05Skimmer: FeedDevLabel.Off.rawValue, Pause05MPmp1: FeedDevLabel.Off.rawValue, Pause05MPmp2: FeedDevLabel.Off.rawValue, Pause05APmp1: FeedDevLabel.Off.rawValue, Pause05APmp2: FeedDevLabel.Off.rawValue, Feed05Duration: FeedDevLabel.Off.rawValue, Feed05Skimmer: FeedDevLabel.Off.rawValue, Feed05MPmp1: FeedDevLabel.Off.rawValue, Feed05MPmp2: FeedDevLabel.Off.rawValue, Feed05APmp1: FeedDevLabel.Off.rawValue, Feed05APmp2: FeedDevLabel.Off.rawValue, Pause06Duration: FeedDevLabel.Off.rawValue, Pause06Skimmer: FeedDevLabel.Off.rawValue, Pause06MPmp1: FeedDevLabel.Off.rawValue, Pause06MPmp2: FeedDevLabel.Off.rawValue, Pause06APmp1: FeedDevLabel.Off.rawValue, Pause06APmp2: FeedDevLabel.Off.rawValue, Feed06Duration: FeedDevLabel.Off.rawValue, Feed06Skimmer: FeedDevLabel.Off.rawValue, Feed06MPmp1: FeedDevLabel.Off.rawValue, Feed06MPmp2: FeedDevLabel.Off.rawValue, Feed06APmp1: FeedDevLabel.Off.rawValue, Feed06APmp2: FeedDevLabel.Off.rawValue, Pause07Duration: FeedDevLabel.Off.rawValue, Pause07Skimmer: FeedDevLabel.Off.rawValue, Pause07MPmp1: FeedDevLabel.Off.rawValue, Pause07MPmp2: FeedDevLabel.Off.rawValue, Pause07APmp1: FeedDevLabel.Off.rawValue, Pause07APmp2: FeedDevLabel.Off.rawValue, Feed07Duration: FeedDevLabel.Off.rawValue, Feed07Skimmer: FeedDevLabel.Off.rawValue, Feed07MPmp1: FeedDevLabel.Off.rawValue, Feed07MPmp2: FeedDevLabel.Off.rawValue, Feed07APmp1: FeedDevLabel.Off.rawValue, Feed07APmp2: FeedDevLabel.Off.rawValue, Pause08Duration: FeedDevLabel.Off.rawValue, Pause08Skimmer: FeedDevLabel.Off.rawValue, Pause08MPmp1: FeedDevLabel.Off.rawValue, Pause08MPmp2: FeedDevLabel.Off.rawValue, Pause08APmp1: FeedDevLabel.Off.rawValue, Pause08APmp2: FeedDevLabel.Off.rawValue, Feed08Duration: FeedDevLabel.Off.rawValue, Feed08Skimmer: FeedDevLabel.Off.rawValue, Feed08MPmp1: FeedDevLabel.Off.rawValue, Feed08MPmp2: FeedDevLabel.Off.rawValue, Feed08APmp1: FeedDevLabel.Off.rawValue, Feed08APmp2: FeedDevLabel.Off.rawValue, Pause09Duration: FeedDevLabel.Off.rawValue, Pause09Skimmer: FeedDevLabel.Off.rawValue, Pause09MPmp1: FeedDevLabel.Off.rawValue, Pause09MPmp2: FeedDevLabel.Off.rawValue, Pause09APmp1: FeedDevLabel.Off.rawValue, Pause09APmp2: FeedDevLabel.Off.rawValue, Feed09Duration: FeedDevLabel.Off.rawValue, Feed09Skimmer: FeedDevLabel.Off.rawValue, Feed09MPmp1: FeedDevLabel.Off.rawValue, Feed09MPmp2: FeedDevLabel.Off.rawValue, Feed09APmp1: FeedDevLabel.Off.rawValue, Feed09APmp2: FeedDevLabel.Off.rawValue, Pause10Duration: FeedDevLabel.Off.rawValue, Pause10Skimmer: FeedDevLabel.Off.rawValue, Pause10MPmp1: FeedDevLabel.Off.rawValue, Pause10MPmp2: FeedDevLabel.Off.rawValue, Pause10APmp1: FeedDevLabel.Off.rawValue, Pause10APmp2: FeedDevLabel.Off.rawValue, Feed10Duration: FeedDevLabel.Off.rawValue, Feed10Skimmer: FeedDevLabel.Off.rawValue, Feed10MPmp1: FeedDevLabel.Off.rawValue, Feed10MPmp2: FeedDevLabel.Off.rawValue, Feed10APmp1: FeedDevLabel.Off.rawValue, Feed10APmp2: FeedDevLabel.Off.rawValue))
         */
        FeedProfileModificationView(feedProfile: FeedProfileMockData(), serverProfile: nil, feedProfileGetData: nil)
    }
}
