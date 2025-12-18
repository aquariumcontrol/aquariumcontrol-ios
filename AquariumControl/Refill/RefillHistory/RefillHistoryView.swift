//
//  RefillHistoryView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
//

import SwiftUI

struct RefillHistoryView<ViewModel>: View where ViewModel: RefillHistoryDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var refillHistoryGetData: ViewModel
    let scope: HistoryScope
      
    var scopeText: String {
        switch scope {
        case .Day: return " last 24h"
        case .Week: return " last 7d"
        }
    }
    
    var body: some View {
        VStack {
            Text("Refill Events of last \(scopeText)")
                .font(.headline)
            
            List {
                ForEach(refillHistoryGetData.refillHistoryData) { refillEvent in
                    HStack {
                        Text("\(refillEvent.timestamp, formatter: DateFormatter.defaultDisplayFormatter):")
                        Text("\(refillEvent.volume, specifier: "%.2f")L")
                    }
                }
            }
        }
        .task {
            await refillHistoryGetData.loadData()
        }
        .refreshable {
            await refillHistoryGetData.loadData()
        }
    }
    
    init(refillHistoryGetData: ViewModel, scope: HistoryScope) {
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
