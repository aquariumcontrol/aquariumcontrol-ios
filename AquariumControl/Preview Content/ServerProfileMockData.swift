//
//  ServerProfileMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.11.23.
//

import CoreData
import Foundation

class ServerProfileMockData: ServerProfileDataProvider {
    static let container = NSPersistentContainer(name: "ServerProfileModel")
    
    static var context: NSManagedObjectContext {
        return container.viewContext
    }
    
    var serverProfileSelection: ServerProfile?
    
    func setDefaultServerProfileUUID(defaultServerProfileUUID: UUID?) {
    }

    func isDefaultProfile(serverProfile: ServerProfile) -> Bool {
        return false
    }
}
