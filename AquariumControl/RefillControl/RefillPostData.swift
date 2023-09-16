//
//  RefillControlPostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

enum RefillCommand {
    case ResetErrors
    case Start
    case Stop
}

@MainActor class RefillPostData: ObservableObject {
    
    func completionHandler() {
        // don't need to wait for anything to complete
    }

    init(serverProfile: ServerProfile?, command: RefillCommand) {
        var subPage: String
        
        switch(command) {
            case .ResetErrors: subPage = "postResetErrorsRefillControl.php"
            case .Start: subPage = "postStartRefillControl.php"
            case .Stop: subPage = "postStopRefillControl.php"
        }
        
        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:nil, completionHandler: completionHandler)
    }
}
