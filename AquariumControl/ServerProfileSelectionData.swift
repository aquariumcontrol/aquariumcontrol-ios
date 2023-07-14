//
//  ServerProfileSelectionData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.07.23.
//

import Foundation
import CoreData

class ServerProfileSelectionData: ObservableObject {
    let container = NSPersistentContainer(name: "AquariumControl")
    
    @Published var serverProfiles: [ServerProfileDisplay] = [
        ServerProfileDisplay(profileName: "Internal", id : UUID(), serverAddress: "internal.server.com", userName: "user1", passWord: "xyz", isDefault: true),
        ServerProfileDisplay(profileName: "External", id : UUID(), serverAddress: "external.server.com", userName: "user2", passWord: "xyz", isDefault: false)
    ]
    
    init() {
        container.loadPersistentStores { description, error in
            if let error = error {
                print("Core Data failed to load: \(error.localizedDescription)")
            }
        }
    }
    
    func addNewController (newController : ServerProfileDisplay) {
        if (newController.isDefault) {
            for var serverProfile in serverProfiles {
                serverProfile.isDefault = false
            }
        }
        serverProfiles.append(newController)
    }
}
