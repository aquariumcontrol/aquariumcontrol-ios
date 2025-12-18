//
//  FeedProfileGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import Foundation

@MainActor
class FeedProfileGetData: FeedProfileDataProvider {
    
    @Published var feedProfileData: [FeedProfile] = []
    
    private let serverProfile: ServerProfile?
    
    init(serverProfile: ServerProfile?) {
        self.serverProfile = serverProfile
    }
    
    func loadData() async {
        guard let serverProfile = self.serverProfile else {
            print("FeedProfileGetData: Invalid server profile.")
            return
        }
        
        do {
            // Updated call to match the API structure:
            // 1. subPage defaults to "api.php" inside GetData
            // 2. We pass the specific action "load_feed_profiles"
            let fetchedData = try await GetData().decodedAsync(
                [FeedProfile].self,
                serverProfile: serverProfile,
                action: "load_feed_profiles"
            )
            
            self.feedProfileData = fetchedData
            
        } catch {
            print("FeedProfileGetData: Error loading data: \(error)")
        }
    }
}
