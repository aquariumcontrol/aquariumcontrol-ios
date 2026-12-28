//
//  RefillHistoryView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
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

/// A view that displays the refill history for the aquarium.
// [impl->SW_REQ__ios__ui_refill_manager]
struct RefillHistoryView<ViewModel, ViewModelServerProfileData>: View where 
    ViewModel: HistoryDataProvider,
    ViewModel.Event == RefillEvent,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    /// The data provider for the refill history.
    var refillHistoryGetData: ViewModel
      
    /// The content and behavior of the view.
    var body: some View {
        PagedHistoryView<ViewModel, ViewModelServerProfileData, VStack>(
            historyGetData: refillHistoryGetData,
            title: "Refill History"
        ) { refillEvent in
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text("\(refillEvent.timestamp, formatter: DateFormatter.defaultDisplayFormatter):")
                    Text("\(refillEvent.event.volume, specifier: "%.2f")L")
                }
                Text("Aborted: \(refillEvent.event.aborted ? "yes" : "no")")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
    
    /// Initializes a new instance of `RefillHistoryView`.
    /// - Parameter refillHistoryGetData: The data provider for the refill history.
    init(refillHistoryGetData: ViewModel) {
        self.refillHistoryGetData = refillHistoryGetData
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// Previews for `RefillHistoryView`.
@MainActor
struct RefillHistory_Previews: PreviewProvider {
    /// The previews to be displayed.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for previewing.
    @MainActor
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
    
    /// The state used for previews.
    @MainActor
    struct RefillHistoryPreviewState {
        /// The mock data provider for the refill history.
        var refillHistoryGetData = RefillHistoryMockData()
    }
}
#endif
