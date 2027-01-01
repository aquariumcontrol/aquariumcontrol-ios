//
//  FeedProfileGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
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

/// Implementation of `FeedProfileDataProvider` that retrieves data from a repository.
@Observable
@MainActor
class FeedProfileGetData: FeedProfileDataProvider {
    /// The list of feed profile containers.
    var feedProfileData: [FeedProfileContainer] = []
    
    /// The repository for feed profiles.
    private let repository: FeedProfilesRepository
    
    /// Initializes the data provider with an optional repository.
    /// - Parameter repository: The repository to use. If nil, uses the shared instance from dependency injection.
    init(repository: FeedProfilesRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.feedProfilesRepository
        
        Task {
            do {
                try await self.repository.profilesFlow.collect(
                    collector: FlowCollector<DataFetchResult<NSArray>> { [weak self] result in
                        self?.handleResult(result)
                    }
                )
            } catch {
                print("Flow collection error: \(error)")
            }
        }
    }
    
    /// Triggers a refresh of the feed profile data from the repository.
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("FeedProfileGetData: Error: \(error)")
        }
    }
    
    /// Creates a new feed profile with the given name via the repository.
    /// - Parameter name: The name of the new profile.
    func createProfile(name: String) async throws {
        guard FeedProfileValidation.isValidProfileName(name) else {
            throw NSError(
                domain: "FeedProfileValidation",
                code: 1,
                userInfo: [
                    NSLocalizedDescriptionKey: "Feed profile name must be alphanumeric without spaces and at most \(FeedProfileValidation.maxProfileNameLength) characters."
                ]
            )
        }
        try await repository.addFeedProfile(feedProfileName: name)
    }
    
    /// Updates an existing feed profile via the repository.
    /// - Parameter feedProfile: The feed profile container to update.
    func updateProfile(feedProfile: FeedProfileContainer) async throws {
        try await repository.updateFeedProfile(modifiedFeedProfile: feedProfile.feedProfile)
    }
    
    /// Deletes a feed profile by its ID via the repository.
    /// - Parameter profileId: The ID of the profile to delete.
    func deleteProfile(profileId: Int) async throws {
        if let profile = repository.findProfileById(profileId: Int32(profileId)) {
            try await repository.deleteFeedProfile(feedProfile: profile)
        }
    }
    
    /// Executes a feed profile by its ID via the repository.
    /// - Parameter profileId: The ID of the profile to execute.
    func executeProfile(profileId: Int) async throws {
        try await repository.executeFeedProfile(profileId: Int32(profileId))
    }

    /// Handles the result of the data fetch from the repository.
    /// - Parameter result: The result of the data fetch.
    private func handleResult(_ result: DataFetchResult<NSArray>) {
        if let success = result as? DataFetchResultSuccess<NSArray> {
            if let items = success.data as? [FeedProfile] {
                self.feedProfileData = items.map { FeedProfileContainer(feedProfile: $0) }
            }
        }
    }
}

#if DEBUG
/// Mock implementation of `FeedProfileDataProvider` for testing and previews.
@MainActor
@Observable
class FeedProfilesMockData: FeedProfileDataProvider {
    /// Mocked feed profile data.
    var feedProfileData: [FeedProfileContainer] = []
    
    /// Shared mock instance.
    static let mock = FeedProfilesMockData()
    
    /// Initializes the mock data provider with sample profiles.
    init() {
        let phases = (1...10).map { FeedProfilePhaseContainer.mock(idx: $0) }
        self.feedProfileData = [
            FeedProfileContainer(profileId: 1, profileName: "StandardFeed", phases: phases),
            FeedProfileContainer(profileId: 2, profileName: "HeavyFeed", phases: phases)
        ]
    }
    
    /// Mock implementation of loadData.
    func loadData() async {}
    /// Mock implementation of createProfile.
    /// - Parameter name: The name of the profile.
    func createProfile(name: String) async throws {}
    /// Mock implementation of updateProfile.
    /// - Parameter feedProfile: The profile to update.
    func updateProfile(feedProfile: FeedProfileContainer) async throws {}
    /// Mock implementation of deleteProfile.
    /// - Parameter profileId: The ID of the profile.
    func deleteProfile(profileId: Int) async throws {}
    /// Mock implementation of executeProfile.
    /// - Parameter profileId: The ID of the profile.
    func executeProfile(profileId: Int) async throws {}
}
#endif
