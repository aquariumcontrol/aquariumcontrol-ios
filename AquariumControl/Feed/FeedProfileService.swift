//
//  FeedProfilePostNewName.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
//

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
            "profileName": newName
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
        feedProfile: FeedProfile
    ) async throws {
        guard let serverProfile = serverProfile else { throw FeedError.invalidProfile }
        
        var parameters: [String: Any] = [
            "profileId": feedProfile.profileId
        ]
        
        // Dynamically generate keys for all 10 phases
        // Matches keys in FeedPostLabel/api.php (e.g., "pause01Duration")
        for (index, phase) in feedProfile.phases.enumerated() {
            let i = index + 1 // 1-based index (01, 02...)
            let fmt = String(format: "%02d", i)
            
            // Helper to convert Bool to "1"/"0"
            let b2s = { (b: Bool) in b ? "1" : "0" }
            
            // Pause Params
            parameters["\(FeedProfileApiParameter.pause.rawValue)\(fmt)\(FeedProfileApiParameter.duration.rawValue)"] = String(phase.pauseDuration * 1000) // conversion to milliseconds
            parameters["\(FeedProfileApiParameter.pause.rawValue)\(fmt)\(FeedProfileApiParameter.skimmer.rawValue)"] = b2s(phase.pauseSkimmer)
            parameters["\(FeedProfileApiParameter.pause.rawValue)\(fmt)\(FeedProfileApiParameter.mainPump1.rawValue)"] = b2s(phase.pauseMainPump1)
            parameters["\(FeedProfileApiParameter.pause.rawValue)\(fmt)\(FeedProfileApiParameter.mainPump2.rawValue)"] = b2s(phase.pauseMainPump2)
            parameters["\(FeedProfileApiParameter.pause.rawValue)\(fmt)\(FeedProfileApiParameter.auxPump1.rawValue)"] = b2s(phase.pauseAuxPump1)
            parameters["\(FeedProfileApiParameter.pause.rawValue)\(fmt)\(FeedProfileApiParameter.auxPump2.rawValue)"] = b2s(phase.pauseAuxPump2)
            
            // Feed Params
            parameters["\(FeedProfileApiParameter.feed.rawValue)\(fmt)\(FeedProfileApiParameter.duration.rawValue)"] = String(phase.feedDuration * 1000) // conversion to milliseconds
            parameters["\(FeedProfileApiParameter.feed.rawValue)\(fmt)\(FeedProfileApiParameter.skimmer.rawValue)"] = b2s(phase.feedSkimmer)
            parameters["\(FeedProfileApiParameter.feed.rawValue)\(fmt)\(FeedProfileApiParameter.mainPump1.rawValue)"] = b2s(phase.feedMainPump1)
            parameters["\(FeedProfileApiParameter.feed.rawValue)\(fmt)\(FeedProfileApiParameter.mainPump2.rawValue)"] = b2s(phase.feedMainPump2)
            parameters["\(FeedProfileApiParameter.feed.rawValue)\(fmt)\(FeedProfileApiParameter.auxPump1.rawValue)"] = b2s(phase.feedAuxPump1)
            parameters["\(FeedProfileApiParameter.feed.rawValue)\(fmt)\(FeedProfileApiParameter.auxPump2.rawValue)"] = b2s(phase.feedAuxPump2)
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
            parameters: ["profileId": profileId]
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
            getParameters: [FeedProfileApiParameter.profileId.rawValue: String(profileId)]
        )
    }
}
