//
//  ServerProfileData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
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

import Foundation
import SharedAquariumControl
import Observation

/// A class that manages server profile data and interactions.
// [impl->SW_REQ__ios__ui_server_profile_management]
@Observable
@MainActor
class ServerProfileData: ServerProfileDataProvider {
    /// The currently selected server profile.
    var serverProfileSelection: SharedAquariumControl.ControllerProfile? {
        didSet {
            if let profile = serverProfileSelection, !isUpdatingFromFlow {
                sessionManager.updateSelectedControllerProfile(controllerProfile: profile)
            }
        }
    }
    
    /// A list of all available server profiles.
    var allProfiles: [SharedAquariumControl.ControllerProfile] = []
    
    /// The ID of the default server profile.
    private var defaultProfileId: Int64?
    
    /// A Boolean value indicating whether the selection is being updated from a data flow.
    private var isUpdatingFromFlow = false

    /// The repository for server profile data.
    private let repository: ServerProfileRepository
    
    /// The session manager for handling session-related tasks.
    private let sessionManager: SessionManager

    /// Initializes a new instance of `ServerProfileData`.
    /// - Parameters:
    ///   - repository: An optional repository for server profile data. Defaults to the shared instance.
    ///   - sessionManager: An optional session manager. Defaults to the shared instance.
    init(repository: ServerProfileRepository? = nil, sessionManager: SessionManager? = nil) {
        self.repository = repository ?? DependencyInjection.shared.serverProfileRepository
        self.sessionManager = sessionManager ?? DependencyInjection.shared.sessionManager
        
        Task {
            do {
                try await self.repository.allProfiles.collect(
                    collector: FlowCollector<NSArray> { [weak self] items in
                        if let profiles = items as? [SharedAquariumControl.ControllerProfile] {
                            self?.allProfiles = profiles
                        }
                    }
                )
            } catch {
                print("Flow collection failed.")
            }
        }
        
        Task {
            do {
                try await self.sessionManager.selectedControllerProfile.collect(
                    collector: FlowCollector<SharedAquariumControl.ControllerProfile?> { [weak self] profile in
                        self?.isUpdatingFromFlow = true
                        self?.serverProfileSelection = profile
                        self?.isUpdatingFromFlow = false
                    }
                )
            } catch {
                print("Flow collection failed.")
            }
        }

        Task {
            do {
                try await self.sessionManager.defaultControllerProfileId.collect(
                    collector: FlowCollector<KotlinLong?> { [weak self] id in
                        self?.defaultProfileId = id?.int64Value
                    }
                )
            } catch {
                print("Flow collection failed.")
            }
        }
    }

    /// Checks if a given profile is the default profile.
    /// - Parameter profile: The profile to check.
    /// - Returns: `true` if it is the default profile, `false` otherwise.
    func isDefaultProfile(profile: SharedAquariumControl.ControllerProfile) -> Bool {
        return profile.id == (defaultProfileId ?? -1)
    }

    /// Sets the ID of the default profile.
    /// - Parameter id: The ID of the default profile.
    func setDefaultProfileId(id: Int64?) {
        if let id = id {
            sessionManager.saveDefaultControllerProfileId(id: id)
        }
    }

    /// Adds a new server profile.
    /// - Parameters:
    ///   - name: The name of the profile.
    ///   - address: The server address.
    ///   - port: The server port.
    ///   - user: The username for authentication.
    ///   - pass: The password for authentication.
    ///   - isDefault: A Boolean value indicating if this should be the default profile.
    func addProfile(name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool) {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard ServerProfileValidation.isValidProfileName(trimmedName) else { return }

        let newProfile = SharedAquariumControl.ControllerProfile(
            id: 0,
            name: trimmedName,
            address: address,
            port: port,
            user: user,
            password: pass
        )
        Task {
            let newId = try await repository.addProfile(profile: newProfile)
            if isDefault {
                setDefaultProfileId(id: newId.int64Value)
                _ = try await sessionManager.selectControllerById(id: newId.int64Value)
            }
        }
    }

    /// Updates an existing server profile.
    /// - Parameters:
    ///   - profile: The profile to update.
    ///   - name: The new name.
    ///   - address: The new address.
    ///   - port: The new port.
    ///   - user: The new username.
    ///   - pass: The new password.
    ///   - isDefault: A Boolean value indicating if this should be the default profile.
    func updateProfile(profile: SharedAquariumControl.ControllerProfile, name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool) {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard ServerProfileValidation.isValidProfileName(trimmedName) else { return }

        profile.name = trimmedName
        profile.address = address
        profile.port = port
        profile.user = user
        profile.password = pass
        
        Task {
            try await repository.updateProfile(profile: profile)
            if isDefault {
                setDefaultProfileId(id: profile.id)
            }
            // If the updated profile is the selected one, we might need to refresh it in SessionManager
            if serverProfileSelection?.id == profile.id {
                sessionManager.updateSelectedControllerProfile(controllerProfile: profile)
            }
        }
    }

    /// Deletes a server profile.
    /// - Parameter profile: The profile to delete.
    func deleteProfile(profile: SharedAquariumControl.ControllerProfile) {
        Task {
            try await repository.deleteProfile(profile: profile)
        }
    }
}

#if DEBUG
/// A mock data provider for server profiles used during development and testing.
@MainActor
@Observable
class ServerProfileMockData: ServerProfileDataProvider {
    /// The currently selected server profile.
    var serverProfileSelection: SharedAquariumControl.ControllerProfile?
    
    /// A list of all available server profiles.
    var allProfiles: [SharedAquariumControl.ControllerProfile] = []
    
    /// The ID of the default server profile.
    private var defaultId: Int64?

    /// Initializes a new instance of `ServerProfileMockData` with sample data.
    init() {
        let primaryMock = SharedAquariumControl.ControllerProfile(
            id: 1,
            name: "Reef Tank",
            address: "192.168.1.100",
            port: 80,
            user: "admin",
            password: "password"
        )
        let secondaryMock = SharedAquariumControl.ControllerProfile(
            id: 2,
            name: "Demo Sim",
            address: "10.0.0.42",
            port: 8080,
            user: "demo",
            password: "password"
        )
        self.allProfiles = [primaryMock, secondaryMock]
        self.serverProfileSelection = primaryMock
        self.defaultId = 1
    }

    /// Checks if a given profile is the default profile.
    /// - Parameter profile: The profile to check.
    /// - Returns: `true` if it is the default profile, `false` otherwise.
    func isDefaultProfile(profile: SharedAquariumControl.ControllerProfile) -> Bool {
        return profile.id == (defaultId ?? -1)
    }

    /// Sets the ID of the default profile.
    /// - Parameter id: The ID of the default profile.
    func setDefaultProfileId(id: Int64?) {
        self.defaultId = id
    }

    /// Mock implementation of adding a profile.
    func addProfile(name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool) {}
    
    /// Mock implementation of updating a profile.
    func updateProfile(profile: SharedAquariumControl.ControllerProfile, name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool) {}
    
    /// Mock implementation of deleting a profile.
    func deleteProfile(profile: SharedAquariumControl.ControllerProfile) {}
}
#endif
