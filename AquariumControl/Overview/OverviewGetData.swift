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
        if (serverProfile.serverAddress != nil) {
            let url = URL(string: "http://\(serverProfile.serverAddress!)/aquarium-web/api/v01/getDataOverview.php")
            if (url != nil) {
                let session = URLSession.shared
                let task = session.dataTask(with: url!) { data, response, error in
                    if let data = data {
                        if let jsonString = String(data: data, encoding: .utf8) {
                            //print("OverviewGetData: jsonString=\(jsonString)")
                            let jsonData = jsonString.data(using: .utf8)!
                            Task {
                                let tempData = try! JSONDecoder().decode(OverviewData.self, from: jsonData)
                                await self.setTableData(tableData: tempData)
                            }
                        }
                    }
                }
                task.resume()
                
            } else {
                print("OverviewGetData: could not create URL object. Server address=\(String(describing: serverProfile.serverAddress!))")
            }
        } else {
            print("OverviewGetData: Invalid server profile")
        }
        // this code is called before completion of the task
        // print("OverviewGetData: tableData.timeStamp=\(tableData.timestamp)")
    }
}
