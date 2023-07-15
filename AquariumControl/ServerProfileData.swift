//
//  ServerProfileSelectionData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.07.23.
//

import CoreData
import Foundation
import SwiftUI

class ServerProfileData: ObservableObject {
    let container = NSPersistentContainer(name: "ServerProfileModel")

    private let userDefaultsKey = "defaultServerProfileUUID"
    
    var defaultServerProfileUUID : UUID?
       
    func setDefaultServerProfileUUID(defaultServerProfileUUID : UUID) {
        self.defaultServerProfileUUID = defaultServerProfileUUID
        UserDefaults.standard.set(defaultServerProfileUUID.uuidString, forKey: userDefaultsKey)
    }
    
    init() {
        if let defaultServerProfileUUIDString = UserDefaults.standard.value(forKey: userDefaultsKey) as? String {
            defaultServerProfileUUID = UUID(uuidString: defaultServerProfileUUIDString)
        }

        container.loadPersistentStores { description, error in
            if let error = error {
                print("Core Data failed to load: \(error.localizedDescription)")
            }
            else
            {
                print("container.loadPersistentStores successful.")
            }
        }
    }
}
