//
//  BallingHistory.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import SwiftUI

struct BallingHistoryView<ViewModel>: View where ViewModel: BallingHistoryDataProvider {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var ballingHistoryGetData: ViewModel
    let scope: HistoryScope
       
    var scopeText: String {
        switch scope {
        case .Day: return " last 24h"
        case .Week: return " last 7d"
        }
    }
    
    var body: some View {
        VStack {
            Text("Balling Events of last \(scopeText)")
                .font(.headline)
            
            List {
                ForEach(ballingHistoryGetData.ballingHistoryData) { ballingEvent in
                    HStack {
                        Text("\(ballingEvent.timestamp, formatter: DateFormatter.defaultDisplayFormatter):")
                        Text("\(ballingEvent.dosingVolume, specifier: "%.2f")ml")
                        Text(ballingEvent.label)
                    }
                }
            }
        }
        .onAppear {
            Task {
                await ballingHistoryGetData.loadData()
            }
        }
        .refreshable {
            // Pull to refresh
            await ballingHistoryGetData.loadData()
        }
    }
    
    init(ballingHistoryGetData: ViewModel, scope: HistoryScope) {
        self.ballingHistoryGetData = ballingHistoryGetData
        self.scope = scope
    }
}
