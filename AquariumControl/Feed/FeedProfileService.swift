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
            subPage: "api.php",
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
            "ProfileName": feedProfile.profileName
        ]
        
        // Dynamically generate keys for all 10 phases
        // Matches keys in FeedPostLabel/api.php (e.g., "pause01Duration")
        for (index, phase) in feedProfile.phases.enumerated() {
            let i = index + 1 // 1-based index (01, 02...)
            let fmt = String(format: "%02d", i)
            
            // Helper to convert Bool to "1"/"0"
            let b2s = { (b: Bool) in b ? "1" : "0" }
            
            // Pause Params
            parameters["pause\(fmt)Duration"] = String(phase.pauseDuration)
            parameters["pause\(fmt)Skimmer"] = b2s(phase.pauseSkimmer)
            parameters["pause\(fmt)MPmp1"]   = b2s(phase.pauseMPmp1)
            parameters["pause\(fmt)MPmp2"]   = b2s(phase.pauseMPmp2)
            parameters["pause\(fmt)APmp1"]   = b2s(phase.pauseAPmp1)
            parameters["pause\(fmt)APmp2"]   = b2s(phase.pauseAPmp2)
            
            // Feed Params
            parameters["feed\(fmt)Duration"] = String(phase.feedDuration)
            parameters["feed\(fmt)Skimmer"] = b2s(phase.feedSkimmer)
            parameters["feed\(fmt)MPmp1"]   = b2s(phase.feedMPmp1)
            parameters["feed\(fmt)MPmp2"]   = b2s(phase.feedMPmp2)
            parameters["feed\(fmt)APmp1"]   = b2s(phase.feedAPmp1)
            parameters["feed\(fmt)APmp2"]   = b2s(phase.feedAPmp2)
        }
        
        try await PostData.send(
            serverProfile: serverProfile,
            subPage: "api.php",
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
            subPage: "api.php",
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
            subPage: "api.php",
            action: "delete_feed_profile",
            parameters: ["profileId": profileId]
        )
    }
}
