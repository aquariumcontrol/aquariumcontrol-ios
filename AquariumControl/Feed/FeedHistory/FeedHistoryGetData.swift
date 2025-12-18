//
//  FeedHistoryGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 03.09.23.
//

import Foundation

@MainActor class FeedHistoryGetData: FeedHistoryDataProvider {
    @Published var feedHistoryData: [FeedEvent] = []
    
    private let serverProfile: ServerProfile?
    private let scope: HistoryScope
    
    init(serverProfile: ServerProfile?, scope: HistoryScope) {
        self.serverProfile = serverProfile
        self.scope = scope
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
        
        // Determine parameters based on scope
        let period = (scope == .Week) ? "7d" : "24h"
        
        do {
            // Fetch directly into [FeedEvent]
            let fetchedData = try await GetData().decodedAsync(
                [FeedEvent].self,
                serverProfile: serverProfile,
                action: "load_feed_log", //
                parameters: ["period": period]
            )
            self.feedHistoryData = fetchedData
        } catch {
            print("FeedHistoryGetData: Error loading data: \(error)")
        }
    }
}
