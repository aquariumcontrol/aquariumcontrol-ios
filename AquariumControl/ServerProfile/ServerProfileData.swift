//
//  ServerProfileSelectionData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.07.23.
//

import CoreData
import Foundation
import SwiftUI

class ServerProfileData: ServerProfileDataProvider {
    static let container = NSPersistentContainer(name: "ServerProfileModel")
    
    static var context: NSManagedObjectContext {
        return container.viewContext
    }
    
    private let userDefaultsKey = "defaultServerProfileUUID"
    
    var defaultServerProfileUUID: UUID?
    
    @Published var serverProfileSelection: ServerProfile?
    
    func isDefaultProfile(serverProfile: ServerProfile) -> Bool {
        return serverProfile.id == defaultServerProfileUUID
    }
    
    func setDefaultServerProfileUUID(defaultServerProfileUUID: UUID?) {
        guard (defaultServerProfileUUID != nil) else {
            print("ServerProfileData: defaultServerProfileUUID is nil.")
            return
        }
        UserDefaults.standard.set(defaultServerProfileUUID?.uuidString, forKey: userDefaultsKey)
        //print("ServerProfileData: Setting default profile UUID to \(defaultServerProfileUUID?.uuidString ?? "nil")")
        self.defaultServerProfileUUID = defaultServerProfileUUID
    }
       
    init() {
        ServerProfileData.container.loadPersistentStores { description, error in
            if let error = error {
                print("ServerProfileData: Core Data failed to load: \(error.localizedDescription)")
            }
        }
        if let defaultServerProfileUUIDString = UserDefaults.standard.value(forKey: self.userDefaultsKey) as? String {
            self.defaultServerProfileUUID = UUID(uuidString: defaultServerProfileUUIDString)
            if self.defaultServerProfileUUID != nil {
                //print("ServerProfileData: Default Server profile UUID is \(self.defaultServerProfileUUID?.uuidString ?? "not available")")
                let predicate = NSPredicate(format: "id == %@", self.defaultServerProfileUUID! as CVarArg)
                let defaultServerFetchRequest = NSFetchRequest<ServerProfile>(entityName: "ServerProfile")
                defaultServerFetchRequest.predicate = predicate
                let defaultServerFetchResults = try? ServerProfileData.container.viewContext.fetch(defaultServerFetchRequest)
                guard(defaultServerFetchResults != nil) else {
                    print("ServerProfileData: fetch result for default server empty.")
                    return
                }
                if defaultServerFetchResults!.isEmpty {
                    print("ServerProfileData: Could not find matching server profile for UUID of default server profile.")
                }
                else {
                    self.serverProfileSelection = defaultServerFetchResults!.first
                    //print("ServerProfileData: Setting profile \(self.serverProfileSelection?.profileName ?? "NIL") as default server profile.")
                }
            }
        }
        else {
            print("ServerProfileData: Could not retrieve UUID of default server from UserDefaults.")
        }
    }
}
