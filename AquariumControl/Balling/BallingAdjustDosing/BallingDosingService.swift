//
//  BallingDosingService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 02.09.23.
//

import Foundation

enum BallingDosingService {
    
    // Define specific error types for better UI feedback
    enum DosingError: Error {
        case invalidProfile
        case uploadFailed(Error)
    }

    /// Uploads the dosing configuration asynchronously
    static func updateDosing(serverProfile: ServerProfile?, ballingSetVal: BallingSetVal) async throws {
        guard let serverProfile = serverProfile else { throw DosingError.invalidProfile }
        
        // Prepare the JSON body parameters
        // Keys must match what api.php expects (e.g. requireParams(['dosingVolume', 'pumpId']))
        let jsonParams: [String: Any] = [
            BallingPostLabel.pumpId.rawValue: ballingSetVal.pumpId,
            BallingPostLabel.dosingVolume.rawValue: ballingSetVal.dosingVolume
        ]
        
        // Call the updated PostData
        try await PostData.send(
            serverProfile: serverProfile,
            subPage: "api.php",                 // Target the single entry point
            action: "update_balling_set_vals",  // Define the routing action
            parameters: jsonParams
        )
    }
}
