//
//  VentilationService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.01.2025.
//

import Foundation

enum VentilationControlService {
    
    enum VentilationError: Error {
        case invalidProfile
        case serverError(String)
    }

    /// Updates the ventilation control parameters
    static func updateVentilationParameters(
        serverProfile: ServerProfile?,
        switchOnTemp: Double,
        switchOffTemp: Double
    ) async throws {
        
        guard let serverProfile = serverProfile else {
            throw VentilationError.invalidProfile
        }
        
        // JSON parameters matching api.php
        let parameters: [String: Any] = [
            VentilationApiParameter.ventilationSwitchOnTemperature.rawValue: switchOnTemp,
            VentilationApiParameter.ventilationSwitchOffTemperature.rawValue: switchOffTemp
        ]
        
        // Send request
        try await PostData.send(
            serverProfile: serverProfile,
            action: "update_ventilation_set_vals",
            parameters: parameters
        )
    }
}
