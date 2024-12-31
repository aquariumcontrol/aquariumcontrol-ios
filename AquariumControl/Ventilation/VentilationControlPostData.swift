//
//  VentilationPostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import Foundation

enum VentilationControlPostLabel: String {
    case ventilationSwitchOnTemp = "ventilationSwitchOnTemp"
    case ventilationSwitchOffTemp = "ventilationSwitchOffTemp"
}

@MainActor class VentilationControlPostData: ObservableObject {
    
    func completionHandler() {
        // don't need to wait for anything to complete
    }
    
    init(serverProfile: ServerProfile?, ventilationSwitchOffTemp: Double, ventilationSwitchOnTemp: Double) {
        let subPage = "postVentilationSetVals.php"
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            VentilationControlPostLabel.ventilationSwitchOffTemp.rawValue: String(ventilationSwitchOffTemp),
            VentilationControlPostLabel.ventilationSwitchOnTemp.rawValue: String(ventilationSwitchOnTemp)
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
