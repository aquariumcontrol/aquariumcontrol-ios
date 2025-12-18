//
//  BallingGetDosingData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

@MainActor class BallingGetDosingData: BallingDosingDataProvider {
    @Published var ballingDosingData: [BallingSetVal] = []
    
    private let serverProfile: ServerProfile?
       
    init(serverProfile: ServerProfile?) {
        self.ballingDosingData = [BallingSetVal]()
        self.serverProfile = serverProfile
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else {
            print("BallingGetDosingData: Invalid server profile.")
            return
        }
               
        do {
            // 2. Use the new decodedAsync method
            let fetchedData = try await GetData().decodedAsync(
                [BallingSetVal].self,
                serverProfile: serverProfile,
                action: "load_balling_set_vals"
            )
            
            // 3. Update the published property
            self.ballingDosingData = fetchedData
        } catch {
            print("BallingGetDosingData: Error loading data: \(error)")
        }
    }
}
