//
//  ServerProfileDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 11.11.23.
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

/// Validation constants and helpers for controller profile fields.
enum ServerProfileValidation {
    /// Maximum allowed number of characters in a controller profile name.
    static let maxProfileNameLength = 12

    /// Returns `true` when the trimmed profile name is non-empty and does not exceed `maxProfileNameLength`.
    static func isValidProfileName(_ name: String) -> Bool {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        return !trimmed.isEmpty && trimmed.count <= maxProfileNameLength
    }

    /// Clamps a profile name string to `maxProfileNameLength` characters.
    static func clampedProfileName(_ name: String) -> String {
        guard name.count > maxProfileNameLength else { return name }
        return String(name.prefix(maxProfileNameLength))
    }
}

/// A protocol that defines the data provider for server profiles.
@MainActor 
protocol ServerProfileDataProvider: AnyObject, Observable {
    /// The currently selected server profile.
    var serverProfileSelection: SharedAquariumControl.ControllerProfile? { get set }
    
    /// A list of all available server profiles.
    var allProfiles: [SharedAquariumControl.ControllerProfile] { get }
    
    /// Adds a new server profile.
    /// - Parameters:
    ///   - name: The name of the profile.
    ///   - address: The server address.
    ///   - port: The server port.
    ///   - user: The username for authentication.
    ///   - pass: The password for authentication.
    ///   - isDefault: A Boolean value indicating if this should be the default profile.
    func addProfile(name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool)
    
    /// Updates an existing server profile.
    /// - Parameters:
    ///   - profile: The profile to update.
    ///   - name: The new name.
    ///   - address: The new address.
    ///   - port: The new port.
    ///   - user: The new username.
    ///   - pass: The new password.
    ///   - isDefault: A Boolean value indicating if this should be the default profile.
    func updateProfile(profile: SharedAquariumControl.ControllerProfile, name: String, address: String, port: Int32, user: String, pass: String, isDefault: Bool)
    
    /// Deletes a server profile.
    /// - Parameter profile: The profile to delete.
    func deleteProfile(profile: SharedAquariumControl.ControllerProfile)
    
    /// Sets the ID of the default profile.
    /// - Parameter id: The ID of the default profile.
    func setDefaultProfileId(id: Int64?)
    
    /// Checks if a given profile is the default profile.
    /// - Parameter profile: The profile to check.
    /// - Returns: `true` if it is the default profile, `false` otherwise.
    func isDefaultProfile(profile: SharedAquariumControl.ControllerProfile) -> Bool
}
