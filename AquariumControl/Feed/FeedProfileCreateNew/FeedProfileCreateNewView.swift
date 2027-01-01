//
//  FeedProfileCreateNewView.swift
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

import SwiftUI

/// A view for creating a new feed profile.
struct FeedProfileCreateNewView<ViewModelFeedProfileData, ViewModelServerProfileData>: View
where ViewModelFeedProfileData: FeedProfileDataProvider, ViewModelServerProfileData: ServerProfileDataProvider {
    
    /// The current server profile data.
    @Environment(ViewModelServerProfileData.self) var serverProfileData
    /// The dismiss action for the view.
    @Environment(\.dismiss) var dismiss
    
    /// The data provider for feed profiles.
    let feedProfileGetData: ViewModelFeedProfileData?

    // Local States
    /// The name of the new profile.
    @State private var newProfileName: String = ""
    /// Indicates if the entered profile name is invalid.
    @State private var profileNameIsInvalid = true
    /// Indicates if the creation process is in progress.
    @State private var isCreating = false
    /// Indicates if an error should be shown.
    @State private var showError = false
    /// The error message to display.
    @State private var errorMessage = ""

    /// The content and behavior of the view.
    var body: some View {
        VStack(spacing: 20) {
            Text("Create a new feed profile")
                .font(.headline)
                .multilineTextAlignment(.center)
            
            VStack(alignment: .leading, spacing: 8) {
                HStack(spacing: 8) {
                    TextField("Enter new profile name", text: $newProfileName)
                        .textFieldStyle(.roundedBorder)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                        .onChange(of: newProfileName) { _, newValue in
                            let clamped = FeedProfileValidation.clampedProfileName(newValue)
                            if clamped != newValue {
                                newProfileName = clamped
                            }
                            validateName(clamped)
                        }
                    Text("\(newProfileName.count)/\(FeedProfileValidation.maxProfileNameLength)")
                        .font(.caption)
                        .monospacedDigit()
                        .foregroundStyle(
                            newProfileName.count >= FeedProfileValidation.maxProfileNameLength
                                ? .orange
                                : .secondary
                        )
                }
                
                Text("Name must be alphanumeric (a-z, 0-9), without spaces, and at most \(FeedProfileValidation.maxProfileNameLength) characters.")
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

    /// Validates the entered profile name.
    /// - Parameter name: The name to validate.
    private func validateName(_ name: String) {
        profileNameIsInvalid = !FeedProfileValidation.isValidProfileName(name)
    }

    /// Triggers the creation of the new profile.
    private func createNewProfile() {
        isCreating = true
        
        Task {
            do {
                if let dataProvider = feedProfileGetData {
                    try await dataProvider.createProfile(name: newProfileName)
                    await dataProvider.loadData()
                    dismiss()
                }
            } catch {
                errorMessage = "An unexpected error occurred: \(error.localizedDescription)"
                showError = true
            }
            
            isCreating = false
        }
    }
    
    /// Initializes the view with a feed profile data provider.
    /// - Parameter feedProfileGetData: The data provider for feed profiles.
    init(feedProfileGetData: ViewModelFeedProfileData?) {
        self.feedProfileGetData = feedProfileGetData
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// Previews for the `FeedProfileCreateNewView`.
@MainActor
struct FeedProfileCreateNew_Previews: PreviewProvider {
    /// The previews for the FeedProfileCreateNewView.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for testing and previewing the view.
    @MainActor
    static var snapshots: PreviewSnapshots<FeedProfilesMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedProfileCreateNew - standard", state: FeedProfilesMockData.mock)
            ],
            configure: { state in
                FeedProfileCreateNewView<FeedProfilesMockData, ServerProfileMockData>(feedProfileGetData: state)
                    .environment(ServerProfileMockData())
            }
        )
    }
}
#endif
