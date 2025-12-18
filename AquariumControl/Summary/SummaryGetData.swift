//
//  SummaryGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
//

import Foundation
import Combine

@MainActor class SummaryGetData: SummaryDataProvider {
    @Published var tableData: SummaryData
    private let serverProfile: ServerProfile?
    private var cancellables = Set<AnyCancellable>()
    
    init(serverProfile: ServerProfile?) {
        self.serverProfile = serverProfile
        self.tableData = SummaryData()
        
        // Listen for requests coming from the Watch via the Manager
        NotificationCenter.default.publisher(for: .requestSummaryUpdate)
            .sink { [weak self] _ in
                Task { await self?.loadData() }
            }
            .store(in: &cancellables)
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
        
        do {
            let fetchedData = try await GetData().decodedAsync(
                SummaryData.self,
                serverProfile: serverProfile,
                action: "load_overview_signals"
            )
            
            self.tableData = fetchedData
            
            // Sync with Watch automatically on every successful fetch
            WatchConnectivityManager.shared.pushSummaryToWatch(data: fetchedData)
            
        } catch {
            print("SummaryGetData: Error: \(error)")
        }
    }
}
