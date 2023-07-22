//
//  Overview.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.07.23.
//

import SwiftUI

class OverviewGetData {
    let url = URL(string: "http://192.168.86.56/aquarium-web/api/v01/getDataOverview.php")
    var tableData: OverviewData
    
    init() {
        self.tableData = OverviewData()
        if (url != nil) {
            URLSession.shared.dataTask(with: url!) { data, response, error in
                if let data = data {
                    if let jsonString = String(data: data, encoding: .utf8) {
                        print(jsonString)
                        let jsonData = jsonString.data(using: .utf8)!
                        self.tableData = try! JSONDecoder().decode(OverviewData.self, from: jsonData)
                    }
                }
            }.resume()
        }
    }
}

struct Overview: View {
    let overviewGetData = OverviewGetData()
    
    var body: some View {
        Text(overviewGetData.tableData.timestamp)
    }
}

struct Overview_Previews: PreviewProvider {
    static var previews: some View {
        Overview()
    }
}
