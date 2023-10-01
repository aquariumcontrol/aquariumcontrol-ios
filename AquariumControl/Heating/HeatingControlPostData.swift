//
//  HeatingPostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 21.09.23.
//

import Foundation

enum HeatingControlPostLabel: String {
    case heatingSwitchOnTemp = "heatingSwitchOnTemp"
    case heatingSwitchOffTemp = "heatingSwitchOffTemp"
}

@MainActor class HeatingControlPostData: ObservableObject {
    
    func completionHandler() {
        // don't need to wait for anything to complete
    }
    
    init(serverProfile: ServerProfile?, heatingSwitchOffTemp: Double, heatingSwitchOnTemp: Double) {
        let subPage = "postHeatingSetVals.php"
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            HeatingControlPostLabel.heatingSwitchOffTemp.rawValue: String(heatingSwitchOffTemp),
            HeatingControlPostLabel.heatingSwitchOnTemp.rawValue: String(heatingSwitchOnTemp)
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
