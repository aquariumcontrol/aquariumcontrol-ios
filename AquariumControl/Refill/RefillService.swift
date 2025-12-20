//
//  RefillService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.01.2025.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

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
            action: "set_refill_state",
            parameters: ["command": command.rawValue]
        )
        
        // Optional: Check specific status if needed
        if response.status != "executed" {
            throw RefillError.commandFailed(response.output ?? "Unknown error")
        }
    }
}
