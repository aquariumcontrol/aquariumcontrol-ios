//
//  FeedScheduleProfile.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
//
//  Modified by Uwe Martin on 04.01.2025 to force update of feed schedule entries in FeedView

import SwiftUI

struct FeedScheduleCreateNewEntryView<ViewModelServerProfileData, ViewModelFeedScheduleData>: View
    where ViewModelServerProfileData: ServerProfileDataProvider,
          ViewModelFeedScheduleData: FeedScheduleEntriesProvider
{
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    var feedProfile: any FeedProfileProvider
    @ObservedObject var feedScheduleGetEntries: ViewModelFeedScheduleData
    @State private var repeatDaily = Bool(true)
    @Binding private var startDateRange: Date
    @State private var selectedExecutionDate: Date

    init(feedProfile: any FeedProfileProvider,
         feedScheduleGetEntries: ViewModelFeedScheduleData,
         startDateRange: Binding<Date>,
         selectedExecutionDate: Date) {
        self.feedProfile = feedProfile
        self.feedScheduleGetEntries = feedScheduleGetEntries
        self._startDateRange = startDateRange
        self._selectedExecutionDate = State(initialValue: selectedExecutionDate)
    }

    var body: some View {
        VStack {
            Text("Schedule execution of profile \(feedProfile.profileName)").font(.headline)
            DatePicker(
                "Execution date",
                selection: $selectedExecutionDate,
                in: startDateRange...,
                displayedComponents: [.date, .hourAndMinute])
            .datePickerStyle(.graphical)
            Toggle("Repeat daily", isOn: $repeatDaily)
                .padding(sides: [.left, .right])
            Button("Create schedule entry") {
                if (serverProfileData.serverProfileSelection != nil) {
                    _ = FeedSchedulePostNewEntry(
                            serverProfile: serverProfileData.serverProfileSelection,
                            feedProfile: feedProfile,
                            feedScheduleGetEntries: feedScheduleGetEntries as! FeedScheduleGetEntries,
                            date: selectedExecutionDate,
                            repeatDaily: repeatDaily)
                }
                dismiss()
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct FeedScheduleCreateNewEntry_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedScheduleCreateNewEntryPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedScheduleCreateNewEntry - standard", state: FeedScheduleCreateNewEntryPreviewState())
            ],
            configure: { state in
                FeedScheduleCreateNewEntryView<ServerProfileMockData, FeedScheduleEntriesMockData>(
                    feedProfile: state.feedProfileMockData,
                    feedScheduleGetEntries: state.feedScheduleEntriesMockData,
                    startDateRange: .constant(state.startDateRange),
                    selectedExecutionDate: state.selectedExecutionDate)
                .environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    struct FeedScheduleCreateNewEntryPreviewState {
        var feedProfileMockData = FeedProfileMockData()
        var feedScheduleEntriesMockData = FeedScheduleEntriesMockData()
        var startDateRange = Date(timeIntervalSinceReferenceDate: 3600)
        var selectedExecutionDate = Date(timeIntervalSinceReferenceDate: 7200)
        var serverProfileMockData = ServerProfileMockData()
    }
}
#endif
