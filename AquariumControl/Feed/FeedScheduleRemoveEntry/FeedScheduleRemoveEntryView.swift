//
//  FeedScheduleRemoveEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import SwiftUI

struct FeedScheduleRemoveEntryView<ViewModelFeedScheduleEntriesProvider>: View where ViewModelFeedScheduleEntriesProvider: FeedScheduleEntriesProvider {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var serverProfileData: ServerProfileData
    @Binding var feedScheduleEntry: FeedScheduleEntry
    var feedScheduleGetEntries: ViewModelFeedScheduleEntriesProvider
   
    var body: some View {
        Text("Feed schedule entry \(feedScheduleEntry.stringRepresentation)").font(.headline)
        Button("Remove feed schedule entry") {
            if serverProfileData.serverProfileSelection != nil {
                if (feedScheduleGetEntries is FeedScheduleGetEntries) {
                    _ = FeedSchedulePostRemoveEntry(serverProfile: serverProfileData.serverProfileSelection, feedScheduleEntry: feedScheduleEntry, feedScheduleGetEntries: feedScheduleGetEntries as? FeedScheduleGetEntries)
                }
            }
            dismiss()
        }
            .buttonStyle(.bordered)
    }
}

struct FeedScheduleRemoveEntryContainerView: View {
    // container is required, because preview cannot generate binding
    // also having environment variable "dismiss" in view causes problems when preview is calling view directly
    
    @State var feedScheduleEntry = FeedScheduleEntry(profileName: "Preview", repeatDaily: true)
    
    var body: some View {
        FeedScheduleRemoveEntryView(feedScheduleEntry: $feedScheduleEntry, feedScheduleGetEntries: FeedScheduleEntriesMockData())
    }
    
}

struct FeedScheduleRemoveEntry_Previews: PreviewProvider {

    static var previews: some View {
        FeedScheduleRemoveEntryContainerView()
    }
}

