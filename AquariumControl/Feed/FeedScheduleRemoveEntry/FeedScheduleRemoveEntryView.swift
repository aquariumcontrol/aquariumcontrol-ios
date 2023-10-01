//
//  FeedScheduleRemoveEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import SwiftUI

struct FeedScheduleRemoveEntryView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var feedScheduleEntry: FeedScheduleEntry
    var serverProfile: ServerProfile?
    var feedScheduleGetEntries: FeedScheduleGetEntries?

    var body: some View {
        Text("Feed schedule entry \(feedScheduleEntry.stringRepresentation)").font(.headline)
        Button("Remove feed schedule entry") {
            if feedScheduleGetEntries != nil && serverProfile != nil {
                _ = FeedSchedulePostRemoveEntry(serverProfile: serverProfile, feedScheduleEntry: feedScheduleEntry, feedScheduleGetEntries: feedScheduleGetEntries)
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
        FeedScheduleRemoveEntryView(feedScheduleEntry: $feedScheduleEntry)
    }
    
}

struct FeedScheduleRemoveEntry_Previews: PreviewProvider {

    static var previews: some View {
        FeedScheduleRemoveEntryContainerView()
    }
}

