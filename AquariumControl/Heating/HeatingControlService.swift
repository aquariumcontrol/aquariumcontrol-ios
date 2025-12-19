//
//  HeatingService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.12.2025.
//

import Foundation

enum HeatingControlService {
    
    enum HeatingError: Error {
        case invalidProfile
        case serverError(String)
    }

    /// Updates the heating control parameters
    static func updateHeatingParameters(
        serverProfile: ServerProfile?,
        switchOnTemp: Double,
        switchOffTemp: Double
    ) async throws {
        
        guard let serverProfile = serverProfile else {
            throw HeatingError.invalidProfile
        }
        
        // Prepare JSON body parameters matching api.php requirements
        let parameters: [String: Any] = [
            HeatingApiParameter.heatingSwitchOnTemperature.rawValue: switchOnTemp,
            HeatingApiParameter.heatingSwitchOffTemperature.rawValue: switchOffTemp
        ]
        
        // Send request
        try await PostData.send(
            serverProfile: serverProfile,
            action: "update_heating_set_vals",
            parameters: parameters
        )
    }
}
