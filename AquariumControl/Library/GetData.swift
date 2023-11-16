//
//  GetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 21.08.23.
//

import Foundation

@MainActor class GetData: ObservableObject {
    
    let apiVersion = "v01"
    
    public func decoded<T: Decodable>(_ objectType: T.Type, serverProfile : ServerProfile, subPage: String, completion: @escaping (T) -> Void) {
        if (serverProfile.serverAddress != nil) {
            let url = URL(string: "http://\(serverProfile.serverAddress!):\(serverProfile.port)/aquarium-web/api/\(apiVersion)/\(subPage)")
            if (url != nil) {
                let session = URLSession.shared
                let task = session.dataTask(with: url!) { data, response, error in
                    if let data = data {
                        if let jsonString = String(data: data, encoding: .utf8) {
                            let jsonData = jsonString.data(using: .utf8)!
                            do {
                                let tempResult = try JSONDecoder().decode(T.self, from: jsonData)
                                completion(tempResult)
                            } catch let error {
                                print("GetData: Error retrieving \(subPage) with API \(self.apiVersion)=\(error)")
                            }
                        }
                    }
                }
                task.resume()
            } else {
                print("GetData: could not create URL object. Server address=\(String(describing: serverProfile.serverAddress!))")
            }
        } else {
            print("GetData: Invalid server profile")
        }
        // this code is called before completion of the task
        // print("OverviewGetData: tableData.timeStamp=\(tableData.timestamp)")
    }
}
