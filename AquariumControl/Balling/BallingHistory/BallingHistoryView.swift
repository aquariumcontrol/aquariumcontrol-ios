//
//  BallingHistoryView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.10.23.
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

/// A view that displays the history of Balling dosing events.
// [impl->SW_REQ__ios__ui_balling_manager]
struct BallingHistoryView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: HistoryDataProvider, 
    ViewModel.Event == BallingEvent,
    ViewModelServerProfileData: ServerProfileDataProvider 
{
    /// The data provider for fetching Balling history.
    var ballingHistoryGetData: ViewModel
    
    /// The content and behavior of the view.
    var body: some View {
        PagedHistoryView<ViewModel, ViewModelServerProfileData, VStack> (
            historyGetData: ballingHistoryGetData,
            title: "Balling History"
        ) { ballingEvent in
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text("\(ballingEvent.timestamp, formatter: DateFormatter.defaultDisplayFormatter):")
                    Text("\(ballingEvent.event.volume, specifier: "%.2f")ml")
                    Text(ballingEvent.event.label)
                }
                Text("Aborted: \(ballingEvent.event.aborted ? "yes" : "no")")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
    
    /// Initializes a new instance of `BallingHistoryView`.
    /// - Parameter ballingHistoryGetData: The data provider for fetching Balling history.
    init(ballingHistoryGetData: ViewModel) {
        self.ballingHistoryGetData = ballingHistoryGetData
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// Previews for the `BallingHistoryView`.
@MainActor
struct BallingHistory_Previews: PreviewProvider {
    /// The previews to display.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for previewing the history view.
    @MainActor
    static var snapshots: PreviewSnapshots<PreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "BallingHistory - Paged View", state: PreviewState()),
            ],
            configure: { state in
                BallingHistoryView<BallingHistoryMockData, ServerProfileMockData>(
                    ballingHistoryGetData: state.mockData
                )
                .environment(ServerProfileMockData())
            }
        )
    }
    
    /// The state used for previews.
    @MainActor
    struct PreviewState {
        /// Mock data for history previews.
        let mockData = BallingHistoryMockData()
    }
}
#endif
