//
//  FeedProfilePostNewName.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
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

enum FeedProfileService {
    // Allowed characters: a-z, A-Z, 0-9
    static let allowedCharacterSet = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789")
    
    enum FeedError: Error {
        case invalidProfile
        case invalidName // Thrown if name contains special chars or is empty
        case creationFailed(Error)
    }
    
    /// Validates the name and sends the create request to the server
    static func createProfile(
        serverProfile: ServerProfile?,
        newName: String
    ) async throws {
        
        // 1. Validate Server Profile
        guard let serverProfile = serverProfile else {
            throw FeedError.invalidProfile
        }
        
        // 2. Validate Name
        if newName.isEmpty {
            print("FeedProfileService: feed profile name is empty.")
            throw FeedError.invalidName
        }
        
        if newName.rangeOfCharacter(from: allowedCharacterSet.inverted) != nil {
            print("FeedProfileService: Name contains invalid characters.")
            throw FeedError.invalidName
        }
        
        // 3. Prepare JSON Parameters
        let parameters: [String: Any] = [
            FeedApiParameter.profileName.rawValue: newName
        ]
        
        // 4. Send Request
        try await PostData.send(
            serverProfile: serverProfile,
            action: "create_feed_profile",
            parameters: parameters
        )
    }
    
    /// Updates the entire profile configuration
    static func updateProfile(
        serverProfile: ServerProfile?,
        feedProfile: FeedProfileContainer
    ) async throws {
        guard let serverProfile = serverProfile else { throw FeedError.invalidProfile }
        
        var parameters: [String: Any] = [
            FeedApiParameter.profileId.rawValue: feedProfile.profileId
        ]
        
        // Dynamically generate keys for all 10 phases
        // Matches keys in FeedPostLabel/api.php (e.g., "pause01Duration")
        for (index, phase) in feedProfile.phases.enumerated() {
            let i = index + 1 // 1-based index (01, 02...)
            let fmt = String(format: "%02d", i)
            
            // Helper to convert Bool to "1"/"0"
            let b2s = { (b: Bool) in b ? "1" : "0" }
            
            // Pause Params
            parameters["\(FeedApiParameter.pause.rawValue)\(fmt)\(FeedApiParameter.duration.rawValue)"] = String(phase.pauseDuration * 1000) // conversion to milliseconds
            parameters["\(FeedApiParameter.pause.rawValue)\(fmt)\(FeedApiParameter.skimmer.rawValue)"] = b2s(phase.pauseSkimmer)
            parameters["\(FeedApiParameter.pause.rawValue)\(fmt)\(FeedApiParameter.mainPump1.rawValue)"] = b2s(phase.pauseMainPump1)
            parameters["\(FeedApiParameter.pause.rawValue)\(fmt)\(FeedApiParameter.mainPump2.rawValue)"] = b2s(phase.pauseMainPump2)
            parameters["\(FeedApiParameter.pause.rawValue)\(fmt)\(FeedApiParameter.auxPump1.rawValue)"] = b2s(phase.pauseAuxPump1)
            parameters["\(FeedApiParameter.pause.rawValue)\(fmt)\(FeedApiParameter.auxPump2.rawValue)"] = b2s(phase.pauseAuxPump2)
            
            // Feed Params
            parameters["\(FeedApiParameter.feed.rawValue)\(fmt)\(FeedApiParameter.duration.rawValue)"] = String(phase.feedDuration * 1000) // conversion to milliseconds
            parameters["\(FeedApiParameter.feed.rawValue)\(fmt)\(FeedApiParameter.skimmer.rawValue)"] = b2s(phase.feedSkimmer)
            parameters["\(FeedApiParameter.feed.rawValue)\(fmt)\(FeedApiParameter.mainPump1.rawValue)"] = b2s(phase.feedMainPump1)
            parameters["\(FeedApiParameter.feed.rawValue)\(fmt)\(FeedApiParameter.mainPump2.rawValue)"] = b2s(phase.feedMainPump2)
            parameters["\(FeedApiParameter.feed.rawValue)\(fmt)\(FeedApiParameter.auxPump1.rawValue)"] = b2s(phase.feedAuxPump1)
            parameters["\(FeedApiParameter.feed.rawValue)\(fmt)\(FeedApiParameter.auxPump2.rawValue)"] = b2s(phase.feedAuxPump2)
        }
        
        try await PostData.send(
            serverProfile: serverProfile,
            action: "update_feed_profile",
            parameters: parameters
        )
    }
       
    static func executeProfile(
        serverProfile: ServerProfile?,
        profileId: Int
    ) async throws {
        guard let serverProfile = serverProfile else { throw FeedError.invalidProfile }
        
        try await PostData.send(
            serverProfile: serverProfile,
            action: "execute_feed_profile",
            parameters: [:],
            getParameters: [FeedApiParameter.profileId.rawValue: String(profileId)]
        )
    }
    
    static func deleteProfile(
        serverProfile: ServerProfile?,
        profileId: Int
    ) async throws {
        guard let serverProfile = serverProfile else { throw FeedError.invalidProfile }
        
        try await PostData.send(
            serverProfile: serverProfile,
            action: "delete_feed_profile",
            parameters: [:],
            getParameters: [FeedApiParameter.profileId.rawValue: String(profileId)]
        )
    }
}
