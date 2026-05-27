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

@Observable
@MainActor
class ServerProfileData: ServerProfileDataProvider {
    var serverProfileSelection: SharedAquariumControl.ControllerProfile? {
        didSet {
            if let profile = serverProfileSelection, !isUpdatingFromFlow {
                sessionManager.updateSelectedControllerProfile(controllerProfile: profile)
            }
        }
    }
    var allProfiles: [SharedAquariumControl.ControllerProfile] = []
    private var defaultProfileId: Int64?
    private var isUpdatingFromFlow = false

    private let repository: ServerProfileRepository
    private let sessionManager: SessionManager

    init(repository: ServerProfileRepository? = nil, sessionManager: SessionManager? = nil) {
        self.repository = repository ?? DependencyInjection.shared.serverProfileRepository
        self.sessionManager = sessionManager ?? DependencyInjection.shared.sessionManager
        
        Task {
            self.repository.allProfiles.collect(
                collector: FlowCollector<NSArray> { [weak self] items in
                    if let profiles = items as? [SharedAquariumControl.ControllerProfile] {
                        self?.allProfiles = profiles
                    }
                },
                completionHandler: { _ in }
            )
        }
        
        Task {
            self.sessionManager.selectedControllerProfile.collect(
                collector: FlowCollector<SharedAquariumControl.ControllerProfile?> { [weak self] profile in
                    self?.isUpdatingFromFlow = true
                    self?.serverProfileSelection = profile
                    self?.isUpdatingFromFlow = false
                },
                completionHandler: { _ in }
            )
        }

        Task {
            self.sessionManager.defaultControllerProfileId.collect(
                collector: FlowCollector<KotlinLong?> { [weak self] id in
                    self?.defaultProfileId = id?.int64Value
                },
                completionHandler: { _ in }
            )
        }
    }

    func isDefaultProfile(profile: SharedAquariumControl.ControllerProfile) -> Bool {
        return profile.id == (defaultProfileId ?? -1)
    }

    func setDefaultProfileId(id: Int64?) {
        if let id = id {
            sessionManager.saveDefaultControllerProfileId(id: id)
        }
    }

    func addProfile(name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool) {
        let newProfile = SharedAquariumControl.ControllerProfile(
            id: 0,
            name: name,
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

    func updateProfile(profile: SharedAquariumControl.ControllerProfile, name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool) {
        profile.name = name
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

    func deleteProfile(profile: SharedAquariumControl.ControllerProfile) {
        Task {
            try await repository.deleteProfile(profile: profile)
        }
    }
}

#if DEBUG
@MainActor
@Observable
class ServerProfileMockData: ServerProfileDataProvider {
    var serverProfileSelection: SharedAquariumControl.ControllerProfile?
    var allProfiles: [SharedAquariumControl.ControllerProfile] = []
    private var defaultId: Int64?

    init() {
        let mock = SharedAquariumControl.ControllerProfile(
            id: 1,
            name: "Mock Controller",
            address: "192.168.1.100",
            port: 80,
            user: "admin",
            password: "password"
        )
        self.allProfiles = [mock]
        self.serverProfileSelection = mock
        self.defaultId = 1
    }

    func isDefaultProfile(profile: SharedAquariumControl.ControllerProfile) -> Bool {
        return profile.id == (defaultId ?? -1)
    }

    func setDefaultProfileId(id: Int64?) {
        self.defaultId = id
    }

    func addProfile(name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool) {}
    func updateProfile(profile: SharedAquariumControl.ControllerProfile, name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool) {}
    func deleteProfile(profile: SharedAquariumControl.ControllerProfile) {}
}
#endif
