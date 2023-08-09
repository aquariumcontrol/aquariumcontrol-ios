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
    
    private var defaultServerProfileUUID: UUID?
    
    @Published var serverProfileSelection: ServerProfile?
    
    func isDefaultProfile(serverProfile: ServerProfile) -> Bool {
        return serverProfile.id == defaultServerProfileUUID
    }
    
    func setDefaultServerProfileUUID(defaultServerProfileUUID: UUID?) {
        guard (defaultServerProfileUUID != nil) else {
            return
        }
        UserDefaults.standard.set(defaultServerProfileUUID?.uuidString, forKey: userDefaultsKey)
        print("Setting default profile UUID to \(defaultServerProfileUUID?.uuidString ?? "nil")")
    }
       
    init() {
        container.loadPersistentStores { description, error in
            if let error = error {
                print("Core Data failed to load: \(error.localizedDescription)")
            }
            else
            {
                print("container.loadPersistentStores successful.")
            }
        }
        if let defaultServerProfileUUIDString = UserDefaults.standard.value(forKey: self.userDefaultsKey) as? String {
            self.defaultServerProfileUUID = UUID(uuidString: defaultServerProfileUUIDString)
            if self.defaultServerProfileUUID != nil {
                print("Default Server profile UUID is \(self.defaultServerProfileUUID?.uuidString ?? "not available")")
                let predicate = NSPredicate(format: "id == %@", self.defaultServerProfileUUID! as CVarArg)
                let defaultServerFetchRequest = NSFetchRequest<ServerProfile>(entityName: "ServerProfile")
                defaultServerFetchRequest.predicate = predicate
                let defaultServerFetchResults = try? container.viewContext.fetch(defaultServerFetchRequest)
                guard(defaultServerFetchResults != nil) else {
                    print("fetch result for default server empty.")
                    return
                }
                if defaultServerFetchResults!.isEmpty {
                    print("Could not find matching server profile for UUID of default server profile.")
                }
                else {
                    self.serverProfileSelection = defaultServerFetchResults!.first
                    print("Setting profile \(self.serverProfileSelection?.profileName ?? "NIL") as default server profile.")
                }
            }
        }
        else {
            print("Could not retrieve UUID of default server from UserDefaults.")
        }
    }
}
