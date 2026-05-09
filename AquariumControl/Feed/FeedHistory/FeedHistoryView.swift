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
    
    var body: some View {        
        VStack {
            Text("Feed History").font(.headline)
            List {
                ForEach(feedHistoryGetData.feedHistoryData) { feedEvent in
                    Text("\(feedEvent.timestamp, formatter: DateFormatter.defaultDisplayFormatter): \(feedEvent.profileName)")
                        .onAppear {
                            if feedEvent == feedHistoryGetData.feedHistoryData.last {
                                Task {
                                    await feedHistoryGetData.loadMoreData()
                                }
                            }
                        }
                }
                
                if feedHistoryGetData.isFetching {
                    HStack {
                        Spacer()
                        ProgressView()
                        Spacer()
                    }
                }
            }
        }
        .onAppear {
            Task {
                await feedHistoryGetData.loadData()
            }
        }
        .refreshable {
            await feedHistoryGetData.loadData()
        }
    }
    
    init(feedHistoryGetData: ViewModel) {
        self.feedHistoryGetData = feedHistoryGetData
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
                .init(name: "FeedHistory - Paged View", state: FeedHistoryPreviewState())
            ],
            configure: { state in
                FeedHistoryView<FeedHistoryMockData, ServerProfileMockData>(
                    feedHistoryGetData: state.feedHistoryGetData
                )
                .environment(ServerProfileMockData())
            }
        )
    }
    
    @MainActor
    struct FeedHistoryPreviewState {
        var feedHistoryGetData = FeedHistoryMockData()
    }
}
#endif
