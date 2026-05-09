//
//  RefillHistoryView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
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

struct RefillHistoryView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: RefillHistoryDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var refillHistoryGetData: ViewModel
      
    var body: some View {
        VStack {
            Text("Refill History")
                .font(.headline)
            
            List {
                ForEach(refillHistoryGetData.refillHistoryData) { refillEvent in
                    HStack {
                        Text("\(refillEvent.timestamp, formatter: DateFormatter.defaultDisplayFormatter):")
                        Text("\(refillEvent.volume, specifier: "%.2f")L")
                    }
                    .onAppear {
                        if refillEvent == refillHistoryGetData.refillHistoryData.last {
                            Task {
                                await refillHistoryGetData.loadMoreData()
                            }
                        }
                    }
                }
                
                if refillHistoryGetData.isFetching {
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
                await refillHistoryGetData.loadData()
            }
        }
        .refreshable {
            await refillHistoryGetData.loadData()
        }
    }
    
    init(refillHistoryGetData: ViewModel) {
        self.refillHistoryGetData = refillHistoryGetData
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct RefillHistory_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<RefillHistoryPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "RefillHistory - Paged View", state: RefillHistoryPreviewState())
            ],
            configure: { state in
                RefillHistoryView<RefillHistoryMockData, ServerProfileMockData>(
                    refillHistoryGetData: state.refillHistoryGetData
                )
                .environment(ServerProfileMockData())
            }
        )
    }
    
    @MainActor
    struct RefillHistoryPreviewState {
        var refillHistoryGetData = RefillHistoryMockData()
    }
}
#endif
