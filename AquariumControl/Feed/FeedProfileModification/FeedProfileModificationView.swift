//
//  FeedProfileModificationView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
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

import SwiftUI

struct FeedProfileModificationView<ViewModelServer>: View
where ViewModelServer: ServerProfileDataProvider {
    
    @EnvironmentObject var serverProfileData: ViewModelServer
    @Environment(\.dismiss) var dismiss
    
    @State var feedProfile: FeedProfile
    // The previous screen's data provider, so we can reload it after delete
    var feedProfileGetData: any FeedProfileDataProvider
    
    @StateObject private var displayData: FeedProfileDisplayData
    
    // Action States
    @State private var isBusy = false
    @State private var activeAlert: ActiveAlert?
    
    enum ActiveAlert: Identifiable {
        case success(String)
        case error(String)
        var id: String {
            switch self {
            case .success(let s): return s
            case .error(let s): return s
            }
        }
    }

    init(feedProfile: FeedProfile, feedProfileGetData: any FeedProfileDataProvider) {
        self.feedProfile = feedProfile
        self.feedProfileGetData = feedProfileGetData
        // Initialize the chart data
        self._displayData = StateObject(wrappedValue: FeedProfileDisplayData(feedProfile: feedProfile))
    }

    var body: some View {
        ScrollView {
            // 1. Chart
            FeedProfileChartView(displayData: displayData)
            
            // 2. Action Buttons
            VStack(spacing: 15) {
                
                // UPDATE
                Button("Update feed profile") {
                    performAction(successMessage: "Profile updated successfully.") {
                        try await FeedProfileService.updateProfile(
                            serverProfile: serverProfileData.serverProfileSelection,
                            feedProfile: feedProfile
                        )
                    }
                }
                .buttonStyle(.borderedProminent)
                
                // EDITORS
                FeedProfileModificationElementsView(
                    feedProfile: $feedProfile,
                    feedProfileDisplayData: displayData
                )
                
                Divider()
                
                // EXECUTE
                Button("Execute feed profile") {
                    performAction(successMessage: "Execution command sent.") {
                        try await FeedProfileService.executeProfile(
                            serverProfile: serverProfileData.serverProfileSelection,
                            profileId: feedProfile.profileId
                        )
                    }
                }
                .buttonStyle(.bordered)
                
                // DELETE
                Button("Delete feed profile", role: .destructive) {
                    performAction(isDelete: true, successMessage: "Profile deleted.") {
                        try await FeedProfileService.deleteProfile(
                            serverProfile: serverProfileData.serverProfileSelection,
                            profileId: feedProfile.profileId
                        )
                    }
                }
                .buttonStyle(.bordered)
            }
            .padding()
            .disabled(isBusy)
        }
        .alert(item: $activeAlert) { alert in
            switch alert {
            case .success(let msg):
                return Alert(title: Text("Success"), message: Text(msg), dismissButton: .default(Text("OK")))
            case .error(let msg):
                return Alert(title: Text("Error"), message: Text(msg), dismissButton: .cancel())
            }
        }
    }
    
    // Helper to handle async actions
    private func performAction(isDelete: Bool = false, successMessage: String, action: @escaping () async throws -> Void) {
        isBusy = true
        Task {
            do {
                try await action()
                if isDelete {
                    await feedProfileGetData.loadData()
                    dismiss()
                } else {
                    activeAlert = .success(successMessage)
                }
            } catch {
                activeAlert = .error(error.localizedDescription)
            }
            isBusy = false
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct FeedProfileModification_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedProfileModificationPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedProfileModification - standard", state: FeedProfileModificationPreviewState())
            ],
            configure: { state in
                FeedProfileModificationView<ServerProfileMockData>(
                    feedProfile: state.feedProfile,
                    feedProfileGetData: state.feedProfileGetData
                ).environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    @MainActor
    struct FeedProfileModificationPreviewState {
        var feedProfile = FeedProfilesMockData.mock.feedProfileData[0]
        var feedProfileGetData = FeedProfilesMockData.mock
        var serverProfileMockData = ServerProfileMockData()
    }
}
#endif
