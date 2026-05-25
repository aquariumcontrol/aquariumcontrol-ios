//
//  ServerProfileData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.07.23.
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import CoreData
import Foundation
import SwiftUI
import Observation

@Observable
class ServerProfileData: ServerProfileDataProvider {
    
    // Singleton Container
    static let container: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "ServerProfileModel")
        container.loadPersistentStores { description, error in
            if let error = error {
                print("ServerProfileData: Core Data failed to load: \(error.localizedDescription)")
            }
        }
        return container
    }()
    
    // Helper to access context easily
    var viewContext: NSManagedObjectContext {
        return Self.container.viewContext
    }
    
    private let userDefaultsKey = "defaultServerProfileUUID"
    var defaultServerProfileUUID: UUID?
    
    var serverProfileSelection: ServerProfile?
    
    init() {
        // Load default selection on startup
        if let uuidString = UserDefaults.standard.string(forKey: userDefaultsKey),
           let uuid = UUID(uuidString: uuidString) {
            
            self.defaultServerProfileUUID = uuid
            
            // Fetch the object for this UUID
            let req: NSFetchRequest<ServerProfile> = ServerProfile.fetchRequest()
            req.predicate = NSPredicate(format: "id == %@", uuid as CVarArg)
            
            if let match = try? viewContext.fetch(req).first {
                self.serverProfileSelection = match
            }
        }
    }
    
    // MARK: - Protocol Implementation
    
    func isDefaultProfile(serverProfile: ServerProfile) -> Bool {
        return serverProfile.id == defaultServerProfileUUID
    }
    
    func setDefaultServerProfileUUID(defaultServerProfileUUID: UUID?) {
        guard let uuid = defaultServerProfileUUID else { return }
        UserDefaults.standard.set(uuid.uuidString, forKey: userDefaultsKey)
        self.defaultServerProfileUUID = uuid
    }
    
    // MARK: - CRUD Operations
    
    func addProfile(name: String, address: String, port: String, user: String, pass: String, isDefault: Bool) {
        let newProfile = ServerProfile(context: viewContext)
        newProfile.id = UUID()
        newProfile.profileName = name
        newProfile.serverAddress = address
        newProfile.port = Int32(port) ?? 80
        newProfile.userName = user
        newProfile.passWord = pass
        
        saveContext()
        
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
        
        saveContext()
        
        if isDefault {
            setDefaultServerProfileUUID(defaultServerProfileUUID: profile.id)
        }
    }
    
    func deleteProfile(_ profile: ServerProfile) {
        // If deleting the active selection, clear it
        if serverProfileSelection == profile {
            serverProfileSelection = nil
        }
        viewContext.delete(profile)
        saveContext()
    }
    
    private func saveContext() {
        if viewContext.hasChanges {
            do {
                try viewContext.save()
            } catch {
                print("ServerProfileData: Error saving context: \(error)")
            }
        }
    }
}


#if DEBUG
@MainActor
@Observable
class ServerProfileMockData: ServerProfileDataProvider {
    var serverProfileSelection: ServerProfile?
    private var defaultServerProfileUUID: UUID?

    // MARK: - Core Data Setup for Mocks
    
    /// Static model to avoid re-parsing during multiple initializations
    private static let managedObjectModel: NSManagedObjectModel = {
        let container = NSPersistentContainer(name: "ServerProfileModel")
        return container.managedObjectModel
    }()

    /// Isolated in-memory container for this instance
    @ObservationIgnored
    let container: NSPersistentContainer

    init() {
        self.container = NSPersistentContainer(name: "ServerProfileModel", managedObjectModel: Self.managedObjectModel)
        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        description.shouldAddStoreAsynchronously = false
        self.container.persistentStoreDescriptions = [description]
        
        self.container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
    }

    var viewContext: NSManagedObjectContext {
        return container.viewContext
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
#endif
