//
//  RefillHistory.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
//

import SwiftUI

struct RefillHistory: View {
    @ObservedObject var refillHistoryGetData: RefillGetData
    let scope: RefillHistoryScope
    let dateFormatter: DateFormatter
    
    func getScopeText(scope: RefillHistoryScope)->String {
        switch (scope) {
        case RefillHistoryScope.Day: return " last 24h"
        case RefillHistoryScope.Week: return " last 7d"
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
    }
    
    init(refillHistoryGetData: RefillGetData, scope: RefillHistoryScope) {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.refillHistoryGetData = refillHistoryGetData
        self.scope = scope
    }
}

struct RefillHistory_Previews: PreviewProvider {
    static var previews: some View {
        RefillHistory(refillHistoryGetData: RefillGetData(serverProfile: ServerProfile(), scope: RefillHistoryScope.Day), scope: RefillHistoryScope.Day)
    }
}
