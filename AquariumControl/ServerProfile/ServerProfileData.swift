//
//  ServerProfileData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 14.07.23.
//

import CoreData
import Foundation
import SwiftUI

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
    
    @Published var serverProfileSelection: ServerProfile?
    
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
