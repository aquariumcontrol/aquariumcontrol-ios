//
//  PagedHistoryView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.05.2026
//

/*
 * Copyright 2026 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in this Software without restriction, including without limitation the rights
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

/// A view that displays a paged list of history events.
// [impl->SW_REQ__ios__kmp_di_and_flow_bridge]
struct PagedHistoryView<ViewModel, ViewModelServerProfileData, Row: View>: View where 
    ViewModel: HistoryDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    /// The server profile data provider.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    /// The view model providing the history data.
    var historyGetData: ViewModel
    /// The title of the view.
    let title: String
    /// A closure that builds a row for a given history event.
    let rowBuilder: (ViewModel.Event) -> Row
      
    /// The content and behavior of the view.
    var body: some View {
        VStack {
            Text(title)
                .font(.headline)
            
            List {
                ForEach(historyGetData.historyData) { event in
                    rowBuilder(event)
                    .onAppear {
                        if event == historyGetData.historyData.last {
                            Task {
                                await historyGetData.loadMoreData()
                            }
                        }
                    }
                }
                
                if historyGetData.isFetching {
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
                await historyGetData.loadData()
            }
        }
        .refreshable {
            await historyGetData.loadData()
        }
    }
    
    /// Initializes a new paged history view.
    /// - Parameters:
    ///   - historyGetData: The view model providing the history data.
    ///   - title: The title of the view.
    ///   - rowBuilder: A closure that builds a row for a given history event.
    init(historyGetData: ViewModel, title: String, @ViewBuilder rowBuilder: @escaping (ViewModel.Event) -> Row) {
        self.historyGetData = historyGetData
        self.title = title
        self.rowBuilder = rowBuilder
    }
}
