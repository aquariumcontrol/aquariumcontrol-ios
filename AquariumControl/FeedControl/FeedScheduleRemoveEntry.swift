//
//  FeedScheduleRemoveEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import SwiftUI

struct FeedScheduleRemoveEntry: View {
    @ObservedObject var serverProfile: ServerProfile
    @Binding var feedScheduleEntry: FeedScheduleEntry
    var body: some View {
        Text("Feed schedule entry \(feedScheduleEntry.stringRepresentation)").font(.headline)
        Button("Remove feed schedule entry") {}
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
