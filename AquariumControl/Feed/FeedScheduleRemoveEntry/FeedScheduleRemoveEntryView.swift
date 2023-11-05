//
//  FeedScheduleRemoveEntry.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import PreviewSnapshots
import SwiftUI

struct FeedScheduleRemoveEntryView<ViewModelFeedScheduleEntriesProvider>: View where ViewModelFeedScheduleEntriesProvider: FeedScheduleEntriesProvider {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var serverProfileData: ServerProfileData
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
                FeedScheduleRemoveEntryView(
                    feedScheduleEntry: .constant(state.feedScheduleEntry),
                    feedScheduleGetEntries: state.feedScheduleGetEntries
                )
            }
        )
    }
    
    struct FeedScheduleRemoveEntryPreviewState {
        var feedScheduleEntry: FeedScheduleEntry
        var feedScheduleGetEntries: FeedScheduleEntriesMockData
        
        init() {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "YYYY-MM-dd HH:mm:ss"
            
            let mockDate = dateFormatter.date(from: "2023-10-16 23:36:00")
            feedScheduleEntry = FeedScheduleEntry(timestamp: mockDate!, profileName: "PreviewRemoveEntry", repeatDaily: false, dateFormatter: dateFormatter)
            feedScheduleGetEntries = FeedScheduleEntriesMockData()
        }

    }
}

