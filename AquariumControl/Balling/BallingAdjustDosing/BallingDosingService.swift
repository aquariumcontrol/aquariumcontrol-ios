//
//  BallingDosingService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 02.09.23.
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
            BallingDosingApiParameter.pumpId.rawValue: ballingSetVal.profile.pumpId,
            BallingDosingApiParameter.dosingVolume.rawValue: ballingSetVal.profile.volume
        ]
        
        // Call the updated PostData
        try await PostData.send(
            serverProfile: serverProfile,
            action: "update_balling_set_vals",  // Define the routing action
            parameters: jsonParams
        )
    }
}
