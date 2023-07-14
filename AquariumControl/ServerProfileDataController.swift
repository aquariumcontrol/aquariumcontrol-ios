//
//  ServerProfileDataController.swift
//  AquariumControl
//
//  Created by Uwe Martin on 12.07.23.
//

import Foundation
import CoreData

class ServerProfileDataController: ObservableObject {
    
    var container: NSPersistentContainer
    
    init(name: String) {
        container = NSPersistentContainer(name: name)
        container.loadPersistentStores { _, error in
            if let error {
                print("CoreData Error: \(error.localizedDescription)")
            }
        }
    }
}
