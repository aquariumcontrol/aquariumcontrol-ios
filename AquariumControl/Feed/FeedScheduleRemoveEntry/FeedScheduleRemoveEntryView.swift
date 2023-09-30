//
//  FeedScheduleRemoveEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import SwiftUI

struct FeedScheduleRemoveEntryView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var serverProfile: ServerProfile
    @Binding var feedScheduleEntry: FeedScheduleEntry
    @ObservedObject var feedScheduleGetEntries: FeedScheduleGetEntries
    
    var body: some View {
        Text("Feed schedule entry \(feedScheduleEntry.stringRepresentation)").font(.headline)
        Button("Remove feed schedule entry") {
            _ = FeedSchedulePostRemoveEntry(serverProfile: serverProfile, feedScheduleEntry: feedScheduleEntry, feedScheduleGetEntries: feedScheduleGetEntries)
            dismiss()
        }
            .buttonStyle(.bordered)
    }
}

/*
 struct FeedScheduleRemoveEntry_Previews: PreviewProvider {
 @State var feedScheduleEntry = FeedScheduleEntry(feedStringScheduleEntry: FeedStringScheduleEntry, dateFormatter: )
 static var previews: some View {
 FeedScheduleRemoveEntry(feedScheduleEntry: <#T##Binding<FeedScheduleEntry>#>)
 }
 }
*/
