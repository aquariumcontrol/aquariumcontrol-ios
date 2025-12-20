//
//  FeedProfileCreateNewView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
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

struct FeedProfileCreateNewView<ViewModelFeedProfileData, ViewModelServerProfileData>: View
where ViewModelFeedProfileData: FeedProfileDataProvider, ViewModelServerProfileData: ServerProfileDataProvider {
    
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    @Environment(\.dismiss) var dismiss
    
    let feedProfileGetData: ViewModelFeedProfileData?

    // Local States
    @State private var newProfileName: String = ""
    @State private var profileNameIsInvalid = true
    @State private var isCreating = false
    @State private var showError = false
    @State private var errorMessage = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Create a new feed profile")
                .font(.largeTitle)
                .multilineTextAlignment(.center)
            
            VStack(alignment: .leading, spacing: 8) {
                TextField("Enter new profile name", text: $newProfileName)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                    .onChange(of: newProfileName) { newValue in
                        validateName(newValue)
                    }
                
                Text("Name must be alphanumeric (a-z, 0-9) without spaces.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .padding(.horizontal)

            Button {
                createNewProfile()
            } label: {
                if isCreating {
                    ProgressView()
                } else {
                    Text("Create")
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(profileNameIsInvalid || isCreating)
            
            Spacer()
        }
        .padding()
        // Prevent user from closing the sheet while network request is active
        .interactiveDismissDisabled(isCreating)
        // Alert for errors
        .alert("Creation Failed", isPresented: $showError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
    }

    private func validateName(_ name: String) {
        if name.isEmpty {
            profileNameIsInvalid = true
            return
        }
        
        // Match the logic from FeedProfileService
        let allowedSet = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789")
        if name.rangeOfCharacter(from: allowedSet.inverted) != nil {
            profileNameIsInvalid = true
        } else {
            profileNameIsInvalid = false
        }
    }

    private func createNewProfile() {
        isCreating = true
        
        Task {
            do {
                // 1. Call the new Service
                try await FeedProfileService.createProfile(
                    serverProfile: serverProfileData.serverProfileSelection,
                    newName: newProfileName
                )
                
                // 2. Refresh the data list in the background
                // Assuming FeedProfileDataProvider protocol requires loadData().
                // If not, you may need to cast this similarly to previous refactorings.
                if let dataProvider = feedProfileGetData {
                    await dataProvider.loadData()
                }
                
                // 3. Dismiss only on success
                dismiss()
                
            } catch FeedProfileService.FeedError.invalidName {
                errorMessage = "The profile name contains invalid characters."
                showError = true
            } catch FeedProfileService.FeedError.invalidProfile {
                errorMessage = "No valid server profile selected."
                showError = true
            } catch {
                errorMessage = "An unexpected error occurred: \(error.localizedDescription)"
                showError = true
            }
            
            isCreating = false
        }
    }
    
    init(feedProfileGetData: ViewModelFeedProfileData?) {
        self.feedProfileGetData = feedProfileGetData
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor // Fix: Ensures the preview context is aligned with the MainActor-isolated mock
struct FeedProfileCreateNew_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedProfilesMockData> {
        PreviewSnapshots(
            configurations: [
                // FIX: Use .mock instead of calling FeedProfilesMockData()
                .init(name: "FeedProfileCreateNew - standard", state: FeedProfilesMockData.mock)
            ],
            configure: { state in
                FeedProfileCreateNewView<FeedProfilesMockData, ServerProfileMockData>(feedProfileGetData: state)
                    .environmentObject(ServerProfileMockData())
            }
        )
    }
}
#endif
