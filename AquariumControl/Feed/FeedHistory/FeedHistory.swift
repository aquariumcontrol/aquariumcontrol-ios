//
//  FeedHistory.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import SwiftUI

struct FeedHistory: View {
    @ObservedObject var feedHistoryGetData: FeedHistoryGetData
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
    }
    
    init(feedHistoryGetData: FeedHistoryGetData, scope: HistoryScope) {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        self.feedHistoryGetData = feedHistoryGetData
        self.scope = scope
    }
}

struct FeedHistory_Previews: PreviewProvider {
    static var previews: some View {
        FeedHistory(feedHistoryGetData: FeedHistoryGetData(serverProfile: ServerProfile(), scope: HistoryScope.Day), scope: HistoryScope.Day)
    }
}

