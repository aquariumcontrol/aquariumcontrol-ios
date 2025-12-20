//
//  FeedScheduleRemoveEntryView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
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

struct FeedScheduleRemoveEntryView<ViewModelFeedScheduleEntriesProvider, ViewModelServerProfileData>: View
where ViewModelFeedScheduleEntriesProvider: FeedScheduleEntriesProvider,
      ViewModelServerProfileData: ServerProfileDataProvider {
    
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    
    // Bindings & Data
    @Binding var feedScheduleEntry: FeedScheduleEntry
    var feedScheduleGetEntries: ViewModelFeedScheduleEntriesProvider
    
    // UI State
    @State private var isRemoving = false
    @State private var showError = false
    @State private var errorMessage = ""
   
    var body: some View {
        VStack(spacing: 20) {
            Text("Confirm Deletion")
                .font(.headline)
                .padding(.top)
            
            Text("Are you sure you want to remove this entry?")
                .foregroundColor(.secondary)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Profile: \(feedScheduleEntry.profileName)") // Assuming entry has this property
                Text("Time: \(feedScheduleEntry.stringRepresentation)")
            }
            .padding()
            .background(Color(UIColor.secondarySystemBackground))
            .cornerRadius(8)
            
            Button(role: .destructive) {
                removeEntry()
            } label: {
                if isRemoving {
                    ProgressView()
                        .tint(.white) // Ensure spinner is visible on red button
                } else {
                    Text("Remove feed schedule entry")
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(isRemoving)
            
            Button("Cancel", role: .cancel) {
                dismiss()
            }
            .disabled(isRemoving)
        }
        .padding()
        .alert("Deletion Failed", isPresented: $showError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
    }
       
    private func removeEntry() {
        isRemoving = true
        
        Task {
            do {
                // 1. Call the service
                try await FeedScheduleService.removeEntry(
                    serverProfile: serverProfileData.serverProfileSelection,
                    entry: feedScheduleEntry
                )
                
                // 2. Refresh the list
                await feedScheduleGetEntries.loadData()
                
                // 3. Dismiss only on success
                dismiss()
                
            } catch {
                errorMessage = "Could not remove entry: \(error.localizedDescription)"
                showError = true
            }
            
            isRemoving = false
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct FeedScheduleRemoveEntry_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedScheduleRemoveEntryPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedScheduleRemoveEntry - standard", state: FeedScheduleRemoveEntryPreviewState())
            ],
            configure: { state in
                FeedScheduleRemoveEntryView<FeedScheduleEntriesMockData, ServerProfileMockData>(
                    feedScheduleEntry: .constant(state.feedScheduleEntry),
                    feedScheduleGetEntries: state.feedScheduleGetEntries
                ).environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    @MainActor
    struct FeedScheduleRemoveEntryPreviewState {
        var feedScheduleEntry: FeedScheduleEntry
        var feedScheduleGetEntries: FeedScheduleEntriesMockData
        var serverProfileMockData: ServerProfileMockData
        
        init() {
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            
            let mockDate = dateFormatter.date(from: "2023-10-16 23:36:00") ?? Date()
            
            // FIX: Updated to match the required signature:
            // init(timestamp:profileName:profileId:isDaily:isWeekly:)
            feedScheduleEntry = FeedScheduleEntry(
                timestamp: mockDate,
                profileName: "PreviewRemoveEntry",
                profileId: 999,
                isDaily: true,
                isWeekly: false
            )
            
            // Initializing MainActor-isolated mocks within a @MainActor context
            self.feedScheduleGetEntries = FeedScheduleEntriesMockData()
            self.serverProfileMockData = ServerProfileMockData()
        }
    }
}
#endif
