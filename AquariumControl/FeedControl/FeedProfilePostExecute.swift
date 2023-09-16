//
//  FeedProfilePostExecute.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
//

import Foundation

@MainActor class FeedProfilePostExecute: ObservableObject {
    
    func completionHandler() {
        // nothing to do
    }
    
    init(serverProfile: ServerProfile?, profileIdToBeExecuted: Int) {
        
        let subPage = "executeFeedProfile.php"
                
        if profileIdToBeExecuted > 0 {  // defensive programming
            let profileIdString = String(profileIdToBeExecuted)

            // setup dictionary with additional parameters
            let additionalParameters: [String: String] = [
                FeedProfilePostLabel.profileId.rawValue: profileIdString
            ]
            
            _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
        }
    }
}
