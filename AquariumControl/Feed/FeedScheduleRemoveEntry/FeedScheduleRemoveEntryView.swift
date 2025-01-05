//
//  FeedScheduleRemoveEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import SwiftUI

struct FeedScheduleRemoveEntryView<ViewModelFeedScheduleEntriesProvider, ViewModelServerProfileData>: View where ViewModelFeedScheduleEntriesProvider: FeedScheduleEntriesProvider, ViewModelServerProfileData: ServerProfileDataProvider {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @Binding var feedScheduleEntry: FeedScheduleEntry
    var feedScheduleGetEntries: ViewModelFeedScheduleEntriesProvider
   
    var body: some View {
        VStack {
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
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct FeedScheduleRemoveEntry_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedScheduleRemoveEntryPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedScheduleRemoveEntry - standard", state: FeedScheduleRemoveEntryPreviewState())
            ],
            configure: { state in
                FeedScheduleRemoveEntryView<FeedScheduleEntriesMockData, ServerProfileMockData>(
                    feedScheduleEntry: .constant(state.feedScheduleEntry),
                    feedScheduleGetEntries: state.feedScheduleGetEntries
                ).environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    struct FeedScheduleRemoveEntryPreviewState {
        var feedScheduleEntry: FeedScheduleEntry
        var feedScheduleGetEntries: FeedScheduleEntriesMockData
        var serverProfileMockData: ServerProfileMockData
        
        init() {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "YYYY-MM-dd HH:mm:ss"
            
            let mockDate = dateFormatter.date(from: "2023-10-16 23:36:00")
            feedScheduleEntry = FeedScheduleEntry(timestamp: mockDate!, profileName: "PreviewRemoveEntry", repeatDaily: false, dateFormatter: dateFormatter)
            feedScheduleGetEntries = FeedScheduleEntriesMockData()
            serverProfileMockData = ServerProfileMockData()
        }

    }
}
#endif
