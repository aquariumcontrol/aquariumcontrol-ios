//
//  RefillHistoryGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
//

import Foundation

@MainActor class RefillHistoryGetData: RefillHistoryDataProvider {
    @Published var refillHistoryData: [RefillEvent] = []
    
    private let serverProfile: ServerProfile?
    private let scope: HistoryScope
    
    init(serverProfile: ServerProfile?, scope: HistoryScope) {
        self.serverProfile = serverProfile
        self.scope = scope
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
        
        let period = (scope == .Week) ? "7d" : "24h"
        
        do {
            // Action: load_refill_log
            let fetchedData = try await GetData().decodedAsync(
                [RefillEvent].self,
                serverProfile: serverProfile,
                action: "load_refill_log",
                parameters: ["period": period]
            )
            self.refillHistoryData = fetchedData
            
        } catch {
            print("RefillHistoryGetData: Error loading data: \(error)")
        }
    }
}
