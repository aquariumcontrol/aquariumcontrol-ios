//
//  BallingHistory.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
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

struct BallingHistoryView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: BallingHistoryDataProvider, 
    ViewModelServerProfileData: ServerProfileDataProvider 
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var ballingHistoryGetData: ViewModel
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

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct BallingHistory_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<PreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "BallingHistory - Day View", state: PreviewState(scope: .Day)),
                .init(name: "BallingHistory - Week View", state: PreviewState(scope: .Week))
            ],
            configure: { state in
                BallingHistoryView<BallingHistoryMockData, ServerProfileMockData>(
                    ballingHistoryGetData: state.mockData,
                    scope: state.scope
                )
                .environment(state.serverProfile)
            }
        )
    }
    
    @MainActor
    struct PreviewState {
        // Initializes on the Main Actor to avoid isolation errors
        let mockData = BallingHistoryMockData()
        let serverProfile = ServerProfileMockData()
        let scope: HistoryScope
    }
}
#endif
