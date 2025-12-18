//
//  BallingGetDosingData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

@MainActor class BallingGetDosingData: BallingDosingDataProvider {
    @Published var ballingDosingData: [BallingSetVal]
    
    func setBallingDosingData(ballingDosingData: [BallingSetVal]) {
        self.ballingDosingData = ballingDosingData
    }
    
    init(serverProfile: ServerProfile?) {
        self.ballingDosingData = [BallingSetVal]()

        guard let serverProfile = serverProfile else {
            print("BallingGetDosingData: Invalid server profile.")
            return
        }

        // Updated subPage to use the action parameter style
        let action = "load_balling_set_vals"
                
        // 1. Wrap the async call in a Task because init is not async
        Task {
            do {
                // 2. Use the new decodedAsync method
                let data = try await GetData().decodedAsync(
                    [BallingSetVal].self,
                    serverProfile: serverProfile,
                    action: action
                )
                
                // 3. Update the published property
                self.setBallingDosingData(ballingDosingData: data)
            } catch {
                print("BallingGetDosingData: Error loading data: \(error)")
            }
        }
    }
}
