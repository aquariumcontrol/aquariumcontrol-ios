//
//  FeedProfileDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 07.10.23.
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
import Observation
import SharedAquariumControl

/// Validation constants and helpers for feed profile fields.
enum FeedProfileValidation {
    /// Maximum allowed number of characters in a feed profile name.
    static let maxProfileNameLength = 12

    /// Allowed ASCII alphanumeric characters for feed profile names.
    private static let allowedCharacters = CharacterSet(
        charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    )

    /// Returns `true` when `name` is non-empty, ASCII alphanumeric without spaces,
    /// and does not exceed `maxProfileNameLength` characters.
    static func isValidProfileName(_ name: String) -> Bool {
        guard !name.isEmpty, name.count <= maxProfileNameLength else {
            return false
        }
        return name.rangeOfCharacter(from: allowedCharacters.inverted) == nil
    }

    /// Clamps a feed profile name string to `maxProfileNameLength` characters.
    static func clampedProfileName(_ name: String) -> String {
        guard name.count > maxProfileNameLength else { return name }
        return String(name.prefix(maxProfileNameLength))
    }
}

/// A protocol defining the data provider for feed profiles.
@MainActor
protocol FeedProfileDataProvider: AnyObject, Observable {
    /// The list of feed profile containers.
    var feedProfileData: [FeedProfileContainer] { get set }
    
    /// Loads the feed profile data.
    func loadData() async
    /// Creates a new feed profile with the given name.
    /// - Parameter name: The name of the new profile.
    func createProfile(name: String) async throws
    /// Updates an existing feed profile.
    /// - Parameter feedProfile: The feed profile container to update.
    func updateProfile(feedProfile: FeedProfileContainer) async throws
    /// Deletes a feed profile by its ID.
    /// - Parameter profileId: The ID of the profile to delete.
    func deleteProfile(profileId: Int) async throws
    /// Executes a feed profile by its ID.
    /// - Parameter profileId: The ID of the profile to execute.
    func executeProfile(profileId: Int) async throws
}
