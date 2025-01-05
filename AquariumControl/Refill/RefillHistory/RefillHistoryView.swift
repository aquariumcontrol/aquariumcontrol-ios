//
//  RefillHistory.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
//

import SwiftUI

struct RefillHistoryView<ViewModelRefillHistoryData>: View where ViewModelRefillHistoryData: RefillHistoryDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var refillHistoryGetData: ViewModelRefillHistoryData
    let scope: HistoryScope
    let dateFormatter: DateFormatter
    
    func getScopeText(scope: HistoryScope)->String {
        switch (scope) {
        case HistoryScope.Day: return " last 24h"
        case HistoryScope.Week: return " last 7d"
        }
    }
    
    var body: some View {
        VStack {
            Text("Refill Events of last \(getScopeText(scope: scope))").font(.headline)
            List {
                ForEach(refillHistoryGetData.refillHistoryData) { refillEvent in
                    Text("\(dateFormatter.string(from: refillEvent.timestamp)): \(refillEvent.volume, specifier: "%.2f")L")
                }
            }
        }
        .refreshable {
            if let serverProfile = serverProfileData.serverProfileSelection {
                // Force a refresh of HeatingControlDataProvider, HeatingDailyStatsDataProvider
                serverProfileData.serverProfileSelection = nil
                serverProfileData.serverProfileSelection = serverProfile
            }
        }
    }
    
    init(refillHistoryGetData: ViewModelRefillHistoryData, scope: HistoryScope) {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.refillHistoryGetData = refillHistoryGetData
        self.scope = scope
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct RefillHistory_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<RefillHistoryPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "RefillHistory - standard", state: RefillHistoryPreviewState())
            ],
            configure: { state in
                RefillHistoryView(refillHistoryGetData: state.refillHistoryGetData, scope: state.historyScope)
            }
        )
    }
    
    struct RefillHistoryPreviewState {
        var refillHistoryGetData = RefillHistoryMockData()
        var historyScope = HistoryScope.Day
    }
}
#endif
