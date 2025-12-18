//
//  RefillService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.01.2025.
//

import Foundation

enum RefillService {
    
    // Helper struct to decode the simple JSON response from set_refill_state
    struct RefillResponse: Decodable {
        let status: String
        let output: String?
    }
    
    enum RefillError: Error {
        case invalidProfile
        case commandFailed(String)
    }

    static func sendCommand(
        serverProfile: ServerProfile?,
        command: RefillCommand
    ) async throws {
        
        guard let serverProfile = serverProfile else {
            throw RefillError.invalidProfile
        }
        
        // Use the generic GetData.decodedAsync
        // Action: set_refill_state
        // Parameter: command
        let response = try await GetData().decodedAsync(
            RefillResponse.self,
            serverProfile: serverProfile,
            action: "set_refill_state", //
            parameters: ["command": command.rawValue]
        )
        
        // Optional: Check specific status if needed
        if response.status != "executed" {
            throw RefillError.commandFailed(response.output ?? "Unknown error")
        }
    }
}
