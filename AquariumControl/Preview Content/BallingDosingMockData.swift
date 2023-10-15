//
//  BallingDosingMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
//

import Foundation

class BallingDosingMockData: BallingDosingDataProvider {
    var ballingDosingData: [BallingSetVal]
    
    init() {
        ballingDosingData = [BallingSetVal]()
        
        ballingDosingData.append(BallingSetVal(pumpId: 1, dosingSpeed: 0.5, dosingVolume: 2.0, label: "PvLbl1"))
        ballingDosingData.append(BallingSetVal(pumpId: 2, dosingSpeed: 0.6, dosingVolume: 2.1, label: "PvLbl2"))
        ballingDosingData.append(BallingSetVal(pumpId: 3, dosingSpeed: 0.7, dosingVolume: 2.2, label: "PvLbl3"))
    }
}
