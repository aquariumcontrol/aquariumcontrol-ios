//
//  FeedScheduleProfile.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
//

import SwiftUI

struct FeedScheduleCreateNewEntryView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var serverProfileData: ServerProfileData
    var feedProfile: any FeedProfileProvider
    @State private var repeatDaily = Bool(true)
    @State private var executionDate = Date()

    init(feedProfile: any FeedProfileProvider) {
        self.feedProfile = feedProfile
    }

    var body: some View {
        VStack {
            Text("Schedule execution of profile \(feedProfile.profileName)").font(.headline)
            DatePicker(
                "Execution date",
                selection: $executionDate,
                in: Date()...,
                displayedComponents: [.date, .hourAndMinute])
            .datePickerStyle(.graphical)
            Toggle("Repeat daily", isOn: $repeatDaily)
                .padding(sides: [.left, .right])
            Button("Create schedule entry") {
                if (serverProfileData.serverProfileSelection != nil) {
                    _ = FeedSchedulePostNewEntry(serverProfile: serverProfileData.serverProfileSelection, feedProfile: feedProfile, date: executionDate, repeatDaily: repeatDaily)
                }
                dismiss()
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

struct FeedScheduleCreateNewEntry_Previews: PreviewProvider {
    static var previews: some View {
        let feedProfileMockData = FeedProfileMockData()
        FeedScheduleCreateNewEntryView(feedProfile: feedProfileMockData)
    }
}
