//
//  BallingGetDosingData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

@MainActor class BallingGetDosingData: BallingDosingDataProvider {
    @Published var ballingDosingStringData: [BallingStringSetVal]
    @Published var ballingDosingData: [BallingSetVal]
    
    func setBallingDosingData(ballingDosingData: [BallingSetVal]) {
        self.ballingDosingData = ballingDosingData
    }
    
    init(serverProfile: ServerProfile?) {
        self.ballingDosingStringData = [BallingStringSetVal]()
        self.ballingDosingData = [BallingSetVal]()

        guard
            let serverProfile = serverProfile
        else {
            print("BallingGetDosingData: Invalid server profile.")
            return
        }

        let subPage = "getBallingSetVals.php"
                
        GetData().decoded([BallingStringSetVal].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempBallingDosingData = [BallingSetVal]()
                        
            for stringSample in data {
                tempBallingDosingData.append(BallingSetVal(ballingStringSetVal: stringSample))
            }
            Task {
                self.setBallingDosingData(ballingDosingData: tempBallingDosingData)
            }
        }
    }
}
