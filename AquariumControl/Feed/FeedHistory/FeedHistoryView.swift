//
//  FeedHistory.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import SwiftUI

struct FeedHistoryView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: FeedHistoryDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var feedHistoryGetData: ViewModel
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

@MainActor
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
                FeedHistoryView<FeedHistoryMockData, ServerProfileMockData>(
                    feedHistoryGetData: state.feedHistoryGetData, 
                    scope: state.historyScope
                )
                .environment(ServerProfileMockData())
            }
        )
    }
    
    @MainActor
    struct FeedHistoryPreviewState {
        var feedHistoryGetData = FeedHistoryMockData()
        var historyScope = HistoryScope.Day
    }
}
#endif
