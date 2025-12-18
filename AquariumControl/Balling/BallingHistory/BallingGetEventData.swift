//
//  BallingGetEventData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

@MainActor
class BallingGetEventData: BallingHistoryDataProvider {
    @Published var ballingHistoryData: [BallingEvent] = []
      
    private let serverProfile: ServerProfile?
    private let scope: HistoryScope
    
    init(serverProfile: ServerProfile?, scope: HistoryScope) {
        self.serverProfile = serverProfile
        self.scope = scope
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
        
        // 1. Define Parameters
        let period = (scope == .Week) ? "7d" : "24h"
        
        do {
            // 2. Fetch using Action and Parameters
            // This replaces the manual "api.php?action=..." string construction
            let fetchedData = try await GetData().decodedAsync(
                [BallingEvent].self,
                serverProfile: serverProfile,
                action: "load_balling_log", //
                parameters: ["period": period]
            )
            self.ballingHistoryData = fetchedData
        } catch {
            print("BallingGetEventData: Error loading data: \(error)")
        }
    }
}
