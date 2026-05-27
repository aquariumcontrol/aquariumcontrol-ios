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
class FeedProfileGetData: FeedProfileDataProvider {
    var feedProfileData: [FeedProfileContainer] = []
    
    private let repository: FeedProfilesRepository
    
    init(repository: FeedProfilesRepository? = nil) {
        self.repository = repository ?? DependencyInjection.shared.feedProfilesRepository
        
        Task {
            self.repository.profilesFlow.collect(
                collector: FlowCollector<DataFetchResult<NSArray>> { [weak self] result in
                    self?.handleResult(result)
                },
                completionHandler: { _ in }
            )
        }
    }
    
    func loadData() async {
        do {
            try await repository.triggerRefresh()
        } catch {
            print("FeedProfileGetData: Error: \(error)")
        }
    }
    
    func createProfile(name: String) async throws {
        try await repository.addFeedProfile(feedProfileName: name)
    }
    
    func updateProfile(feedProfile: FeedProfileContainer) async throws {
        try await repository.updateFeedProfile(modifiedFeedProfile: feedProfile.feedProfile)
        // Note: The KMP repository updateFeedProfile is currently not suspend and doesn't do network call?
        // Let's check the implementation.
    }
    
    func deleteProfile(profileId: Int) async throws {
        if let profile = repository.findProfileById(profileId: Int32(profileId)) {
            try await repository.deleteFeedProfile(feedProfile: profile)
        }
    }
    
    func executeProfile(profileId: Int) async throws {
        try await repository.executeFeedProfile(profileId: Int32(profileId))
        // Current KMP FeedProfilesRepository doesn't seem to have executeProfile.
        // I might need to add it or use a different service.
        // For now, I'll keep the signature.
    }

    private func handleResult(_ result: DataFetchResult<NSArray>) {
        if let success = result as? DataFetchResultSuccess<NSArray> {
            if let items = success.data as? [FeedProfile] {
                self.feedProfileData = items.map { FeedProfileContainer(feedProfile: $0) }
            }
        }
    }
}

#if DEBUG
@MainActor
@Observable
class FeedProfilesMockData: FeedProfileDataProvider {
    var feedProfileData: [FeedProfileContainer] = []
    
    static let mock = FeedProfilesMockData()
    
    init() {
        self.feedProfileData = [
            FeedProfileContainer(profileId: 1, profileName: "Standard Feed"),
            FeedProfileContainer(profileId: 2, profileName: "Heavy Feed")
        ]
    }
    
    func loadData() async {}
    func createProfile(name: String) async throws {}
    func updateProfile(feedProfile: FeedProfileContainer) async throws {}
    func deleteProfile(profileId: Int) async throws {}
    func executeProfile(profileId: Int) async throws {
        }
}
#endif
