//
//  FeedScheduleGetEntries.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import Foundation

@MainActor
class FeedScheduleGetEntries: ObservableObject, FeedScheduleEntriesProvider {
    @Published var feedScheduleEntries: [FeedScheduleEntry] = []
    
    private let serverProfile: ServerProfile?
    
    init(serverProfile: ServerProfile?) {
        self.serverProfile = serverProfile
        // Initial load is now handled by the View via .task,
        // but we can keep it here if desired.
    }
    
    /// Conformance to FeedScheduleEntriesProvider protocol
    func loadData() async {
        guard let serverProfile = self.serverProfile else {
            print("FeedScheduleGetEntries: Invalid server profile.")
            return
        }
        
        do {
            // Updated to use the centralized api.php with the specific action.
            // This handles the basic auth and JSON decoding automatically.
            let fetchedData = try await GetData().decodedAsync(
                [FeedScheduleEntry].self,
                serverProfile: serverProfile,
                action: "load_feed_schedule"
            )
            
            self.feedScheduleEntries = fetchedData
            
        } catch {
            print("FeedScheduleGetEntries: Error loading data: \(error)")
        }
    }
}
