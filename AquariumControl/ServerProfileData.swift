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
    
    @Published var serverProfileSelection: ServerProfile?
      
    func setDefaultServerProfileUUID(defaultServerProfileUUID : UUID?) {
        guard (defaultServerProfileUUID != nil) else {
            return
        }
        UserDefaults.standard.set(defaultServerProfileUUID?.uuidString, forKey: userDefaultsKey)
        print("Setting default profile UUID to \(defaultServerProfileUUID?.uuidString ?? "nil")")
    }
       
    init() {
        if let defaultServerProfileUUIDString = UserDefaults.standard.value(forKey: userDefaultsKey) as? String {
            let defaultServerProfileUUID = UUID(uuidString: defaultServerProfileUUIDString)
            if defaultServerProfileUUID != nil {
                print("Default Server profile UUID is \(defaultServerProfileUUID?.uuidString ?? "not available")")
            }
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
