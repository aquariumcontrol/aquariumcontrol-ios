//
//  ServerProfileMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.11.23.
//

import CoreData
import Foundation

class ServerProfileMockData: ServerProfileDataProvider {
    @Published var serverProfileSelection: ServerProfile?
    private var defaultServerProfileUUID: UUID?

    // MARK: - Core Data Setup for Mocks
    
    /// In-memory container to allow FetchRequests in Previews to work without disk persistence
    static let container: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "ServerProfileModel")
        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        container.persistentStoreDescriptions = [description]
        
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
        return container
    }()

    var viewContext: NSManagedObjectContext {
        return Self.container.viewContext
    }

    // MARK: - Protocol Implementation

    func isDefaultProfile(serverProfile: ServerProfile) -> Bool {
        return serverProfile.id == defaultServerProfileUUID
    }
    
    func setDefaultServerProfileUUID(defaultServerProfileUUID: UUID?) {
        self.defaultServerProfileUUID = defaultServerProfileUUID
    }

    // MARK: - CRUD Operations (Mocked)

    func addProfile(name: String, address: String, port: String, user: String, pass: String, isDefault: Bool) {
        let newProfile = ServerProfile(context: viewContext)
        newProfile.id = UUID()
        newProfile.profileName = name
        newProfile.serverAddress = address
        newProfile.port = Int32(port) ?? 80
        newProfile.userName = user
        newProfile.passWord = pass
        
        if isDefault {
            setDefaultServerProfileUUID(defaultServerProfileUUID: newProfile.id)
            self.serverProfileSelection = newProfile
        }
    }

    func updateProfile(_ profile: ServerProfile, name: String, address: String, port: String, user: String, pass: String, isDefault: Bool) {
        profile.profileName = name
        profile.serverAddress = address
        profile.port = Int32(port) ?? 80
        profile.userName = user
        profile.passWord = pass
        
        if isDefault {
            setDefaultServerProfileUUID(defaultServerProfileUUID: profile.id)
        }
    }

    func deleteProfile(_ profile: ServerProfile) {
        if serverProfileSelection == profile {
            serverProfileSelection = nil
        }
        viewContext.delete(profile)
    }
}
