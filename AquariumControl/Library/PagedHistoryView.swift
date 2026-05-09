//
//  PagedHistoryView.swift
//  AquariumControl
//

import SwiftUI

struct PagedHistoryView<ViewModel, ViewModelServerProfileData, Row: View>: View where 
    ViewModel: HistoryDataProvider,
    ViewModelServerProfileData: ServerProfileDataProvider
{
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    var historyGetData: ViewModel
    let title: String
    let rowBuilder: (ViewModel.Event) -> Row
      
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
    
    init(historyGetData: ViewModel, title: String, @ViewBuilder rowBuilder: @escaping (ViewModel.Event) -> Row) {
        self.historyGetData = historyGetData
        self.title = title
        self.rowBuilder = rowBuilder
    }
}
