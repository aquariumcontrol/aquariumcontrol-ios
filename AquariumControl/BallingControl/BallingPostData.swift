//
//  BallingPostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 02.09.23.
//

import Foundation

enum BallingPostLabel: String {
    case pumpId = "pumpid"
    case speed = "dosingspeed"
    case volume = "dosingvolume"
}

@MainActor class BallingPostData: ObservableObject {
    
    func completionHandler() {
        // don't need to wait for anything to complete
    }
    
    init(serverProfile: ServerProfile?, ballingSetVal : BallingSetVal) {
        let subPage = "postBallingSetVals.php"
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            BallingPostLabel.pumpId.rawValue: String(ballingSetVal.pumpId),
            BallingPostLabel.speed.rawValue: String(ballingSetVal.dosingSpeed),
            BallingPostLabel.volume.rawValue: String(ballingSetVal.dosingVolume)
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
