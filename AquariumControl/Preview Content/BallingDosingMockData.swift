//
//  BallingDosingMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

class BallingDosingMockData: BallingDosingDataProvider {
    func loadData() async {
        // do nothing
    }
    
    var ballingDosingData: [BallingSetVal]
    
    init() {
        ballingDosingData = [BallingSetVal]()
        
        ballingDosingData.append(BallingSetVal(pumpId: 1, dosingVolume: 2.0, label: "PvLbl1"))
        ballingDosingData.append(BallingSetVal(pumpId: 2, dosingVolume: 2.1, label: "PvLbl2"))
        ballingDosingData.append(BallingSetVal(pumpId: 3, dosingVolume: 2.2, label: "PvLbl3"))
    }
}
