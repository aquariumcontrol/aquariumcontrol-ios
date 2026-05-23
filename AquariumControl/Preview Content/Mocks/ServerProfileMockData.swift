//
//  ServerProfileMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.11.23.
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
#if DEBUG
import CoreData
import Foundation
import Observation

@Observable
@MainActor
final class ServerProfileMockData: ServerProfileDataProvider {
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
