//
//  OverviewGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
//

import Foundation

@MainActor class OverviewGetData: ObservableObject {
    @Published var tableData: OverviewData
       
    init(serverProfile : ServerProfile) {
        self.tableData = OverviewData()
        if (serverProfile.serverAddress != nil) {
            let url = URL(string: "http://\(serverProfile.serverAddress!)/aquarium-web/api/v01/getDataOverview.php")
            if (url != nil) {
                URLSession.shared.dataTask(with: url!) { data, response, error in
                    if let data = data {
                        if let jsonString = String(data: data, encoding: .utf8) {
                            //print("OverviewGetData: jsonString=\(jsonString)")
                            let jsonData = jsonString.data(using: .utf8)!
                            self.tableData = try! JSONDecoder().decode(OverviewData.self, from: jsonData)
                        }
                    }
                }
                .resume()
                
            } else {
                print("OverviewGetData: could not create URL object. Server address=\(String(describing: serverProfile.serverAddress!))")
            }
        } else {
            print("OverviewGetData: Invalid server profile")
        }
        print("OverviewGetData: tableData.timeStamp=\(tableData.timestamp)")
    }
}
