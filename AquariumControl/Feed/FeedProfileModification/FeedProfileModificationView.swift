//
//  FeedProfileDisplay.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

//
//  FeedProfileModificationView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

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
                FeedProfileModificationView<FeedProfileMockData, ServerProfileMockData>(
                    feedProfile: state.feedProfile,
                    feedProfileGetData: state.feedProfileGetData
                ).environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    struct FeedProfileModificationPreviewState {
        var feedProfile = FeedProfileMockData()
        var feedProfileGetData = FeedProfilesMockData()
        var serverProfileMockData = ServerProfileMockData()
    }
}
#endif

