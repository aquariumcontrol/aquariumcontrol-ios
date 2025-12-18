//
//  ServerProfileDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.11.23.
//

import Foundation
import CoreData

protocol ServerProfileDataProvider: ObservableObject {
    var serverProfileSelection: ServerProfile? { get set }
    
    // Core Data Management
    func addProfile(name: String, address: String, port: String, user: String, pass: String, isDefault: Bool)
    func updateProfile(_ profile: ServerProfile, name: String, address: String, port: String, user: String, pass: String, isDefault: Bool)
    func deleteProfile(_ profile: ServerProfile)
    
    // Selection Logic
    func setDefaultServerProfileUUID(defaultServerProfileUUID: UUID?)
    func isDefaultProfile(serverProfile: ServerProfile) -> Bool
}
