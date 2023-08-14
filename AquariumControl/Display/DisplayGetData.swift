//
//  OverviewGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
//

import Foundation

@MainActor class DisplayGetData: ObservableObject {
    @Published var chartData: [DisplayDataSample]
    var tempStringData: [DisplayDataStringSample]
    var tempValueData : [DisplayDataSample]
    
    init(serverProfile : ServerProfile) {
        tempStringData = [DisplayDataStringSample]()
        tempValueData = [DisplayDataSample]()
        chartData = [DisplayDataSample]()
        if (serverProfile.serverAddress != nil) {
            let urlString = "http://\(serverProfile.serverAddress!)/aquarium-web/api/v01/getDataStartStopwRes.php?startdate=2023-08-13&starttime=13:00:31&stopdate=2023-08-14&stoptime=13:00:31&resolution=day"
            let url = URL(string: urlString)
            if (url != nil) {
                URLSession.shared.dataTask(with: url!) { data, response, error in
                    if let data = data {
                            do {
                                let decoder = JSONDecoder()
                                self.tempStringData = try decoder.decode([DisplayDataStringSample].self, from: data)
                                print("DisplayGetData: data=\(data)")
                                print("DisplayGetData: Parsed \(self.tempStringData.count) samples.")
                            } catch {
                                print("DisplayGetData: Downloaded from \(urlString)")
                                print("DisplayGetData: Error when parsing JSON: \(error)")
                                print("DisplayGetData: data=\(data)");
                            }
                        }
                    }
                .resume()
            } else {
                print("DisplayGetData: could not create URL object. Server address=\(String(describing: serverProfile.serverAddress!))")
            }
        } else {
            print("DisplayGetData: Invalid server profile")
        }
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss"
        for sample in tempStringData {
            tempValueData.append(DisplayDataSample(displayDataStringSample: sample, dateFormatter: dateFormatter))
        }
        chartData = tempValueData
    }
}
