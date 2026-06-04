//
//  PagedHistoryView.swift
//  AquariumControl
//

import SwiftUI

/// A view that displays a paged list of history events.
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
