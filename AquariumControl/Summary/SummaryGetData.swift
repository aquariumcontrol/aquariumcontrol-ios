//
//  OverviewGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
//

import Foundation

@MainActor class SummaryGetData: SummaryDataProvider {
    @Published var tableData: SummaryData
    
    func setTableData(tableData: SummaryData) {
        self.tableData = tableData
    }
    
    init(serverProfile : ServerProfile) {
        self.tableData = SummaryData()
        GetData().decoded(SummaryData.self, serverProfile: serverProfile, subPage: "getDataOverview.php") {
            data in
            Task {
                self.setTableData(tableData: data)
            }
        }
    }
}
