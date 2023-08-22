//
//  OverviewGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
//

import Foundation

@MainActor class OverviewGetData: ObservableObject {
    @Published var tableData: OverviewData
    
    func setTableData(tableData: OverviewData) {
        self.tableData = tableData
    }
    
    init(serverProfile : ServerProfile) {
        self.tableData = OverviewData()
        GetData().decoded(OverviewData.self, serverProfile: serverProfile, subPage: "getDataOverview.php") {
            data in
            Task {
                self.setTableData(tableData: data)
            }
        }
    }
}
