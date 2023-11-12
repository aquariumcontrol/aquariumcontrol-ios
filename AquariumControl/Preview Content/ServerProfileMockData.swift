//
//  ServerProfileMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.11.23.
//

import CoreData
import Foundation

class ServerProfileMockData: ServerProfileDataProvider {
    static let managedObjectContext = NSManagedObjectContext(concurrencyType: .mainQueueConcurrencyType)

    var serverProfileSelection: ServerProfile?
    
    func setDefaultServerProfileUUID(defaultServerProfileUUID: UUID?) {
    }

    func isDefaultProfile(serverProfile: ServerProfile) -> Bool {
        return false
    }
    
/*    lazy var persistentContainer: NSPersistentContainer = {
        let description = NSPersistentStoreDescription()
        description.url = URL(fileURLWithPath: "/dev/null")
        let container = NSPersistentContainer(name: "ServerProfileModel")
        container.persistentStoreDescriptions = [description]
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
        return container
    }() */
}
