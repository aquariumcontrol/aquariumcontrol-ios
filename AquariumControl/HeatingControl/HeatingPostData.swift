//
//  HeatingPostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 21.09.23.
//

import Foundation

enum HeatingPostLabel: String {
    case heatingSwitchOnTemp = "heatingSwitchOnTemp"
    case heatingSwitchOffTemp = "heatingSwitchOffTemp"
}

@MainActor class HeatingPostData: ObservableObject {
    
    func completionHandler() {
        // don't need to wait for anything to complete
    }
    
    init(serverProfile: ServerProfile?, heatingSwitchOffTemp: Double, heatingSwitchOnTemp: Double) {
        let subPage = "postHeatingSetVals.php"
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            HeatingPostLabel.heatingSwitchOffTemp.rawValue: String(heatingSwitchOffTemp),
            HeatingPostLabel.heatingSwitchOnTemp.rawValue: String(heatingSwitchOnTemp)
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
