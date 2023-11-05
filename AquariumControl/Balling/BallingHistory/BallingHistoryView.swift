//
//  BallingHistory.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import PreviewSnapshots
import SwiftUI

struct BallingHistoryView<ViewModelBallingHistory>: View where ViewModelBallingHistory: BallingHistoryDataProvider {
    @ObservedObject var ballingHistoryGetData: ViewModelBallingHistory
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
            Text("Balling Events of last \(getScopeText(scope: scope))").font(.headline)
            List {
                ForEach(ballingHistoryGetData.ballingHistoryData) { ballingEvent in
                    Text("\(dateFormatter.string(from: ballingEvent.timestamp)): \(ballingEvent.dosingVolume, specifier: "%.2f")ml \(ballingEvent.label)")
                }
            }
        }
    }
    
    init(ballingHistoryGetData: ViewModelBallingHistory, scope: HistoryScope) {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.ballingHistoryGetData = ballingHistoryGetData
        self.scope = scope
    }
}
/*
struct BallingHistory_Previews: PreviewProvider {
    static var previews: some View {
        BallingHistoryView(ballingHistoryGetData: BallingHistoryMockData(), scope: HistoryScope.Day)
    }
}
*/
struct BallingHistory_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<BallingHistoryPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "BallingHistory - standard", state: BallingHistoryPreviewState())
            ],
            configure: { state in
                BallingHistoryView(ballingHistoryGetData: state.ballingHistoryGetData, scope: state.historyScope)
            }
        )
    }
    
    struct BallingHistoryPreviewState {
        var ballingHistoryGetData = BallingHistoryMockData()
        var historyScope = HistoryScope.Day
    }
}

