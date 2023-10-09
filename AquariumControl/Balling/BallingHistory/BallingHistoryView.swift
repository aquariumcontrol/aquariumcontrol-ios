//
//  BallingHistory.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import SwiftUI

struct BallingHistoryView: View {
    @ObservedObject var ballingHistoryGetData: BallingGetEventData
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
    
    init(ballingHistoryGetData: BallingGetEventData, scope: HistoryScope) {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.ballingHistoryGetData = ballingHistoryGetData
        self.scope = scope
    }
}

struct BallingHistory_Previews: PreviewProvider {
    static var previews: some View {
        BallingHistoryView(ballingHistoryGetData: BallingGetEventData(serverProfile: ServerProfile(), scope: HistoryScope.Day), scope: HistoryScope.Day)
    }
}
