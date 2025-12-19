//
//  FeedHistory.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import SwiftUI

struct FeedHistoryView<ViewModel>: View where ViewModel: FeedHistoryDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var feedHistoryGetData: ViewModel
    private let scope: HistoryScope
    private let dateFormatter: DateFormatter
    
    func getScopeText(scope: HistoryScope)->String {
        switch (scope) {
        case HistoryScope.Day: return " last 24h"
        case HistoryScope.Week: return " last 7d"
        }
    }
    
    var body: some View {
        VStack {
            Text("Feed Events of last \(getScopeText(scope: scope))").font(.headline)
            List {
                ForEach(feedHistoryGetData.feedHistoryData) { feedEvent in
                    Text("\(dateFormatter.string(from: feedEvent.timestamp)): \(feedEvent.profileName)")
                }
            }
        }
        .onAppear {
            Task {
                await feedHistoryGetData.loadData()
            }
        }
        .refreshable {
            if let serverProfile = serverProfileData.serverProfileSelection {
                serverProfileData.serverProfileSelection = nil
                serverProfileData.serverProfileSelection = serverProfile
            }
            await feedHistoryGetData.loadData()
        }
    }
    
    init(feedHistoryGetData: ViewModel, scope: HistoryScope) {
        dateFormatter = DateFormatter.defaultDisplayFormatter
        self.feedHistoryGetData = feedHistoryGetData
        self.scope = scope
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct FeedHistory_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedHistoryPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedHistory - standard", state: FeedHistoryPreviewState())
            ],
            configure: { state in
                FeedHistoryView(feedHistoryGetData: state.feedHistoryGetData, scope: state.historyScope)
            }
        )
    }
    
    struct FeedHistoryPreviewState {
        var feedHistoryGetData = FeedHistoryMockData()
        var historyScope = HistoryScope.Day
    }
}
#endif
