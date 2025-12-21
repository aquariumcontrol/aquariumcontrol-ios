//
//  FeedScheduleCreateNewEntryView.swift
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

struct FeedScheduleCreateNewEntryView<ViewModelServerProfileData, ViewModelFeedScheduleData>: View
    where ViewModelServerProfileData: ServerProfileDataProvider,
          ViewModelFeedScheduleData: FeedScheduleEntriesProvider
{
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData
    
    // Data Dependencies
    var feedProfile: any FeedProfileProvider
    @ObservedObject var feedScheduleGetEntries: ViewModelFeedScheduleData
    
    // Bindings & State
    @Binding var startDateRange: Date
    @State private var selectedExecutionDate: Date
    @State private var repeatDaily = true
    
    // Loading & Error State
    @State private var isCreating = false
    @State private var showError = false
    @State private var errorMessage = ""

    init(feedProfile: any FeedProfileProvider,
         feedScheduleGetEntries: ViewModelFeedScheduleData,
         startDateRange: Binding<Date>,
         selectedExecutionDate: Date) {
        self.feedProfile = feedProfile
        self.feedScheduleGetEntries = feedScheduleGetEntries
        self._startDateRange = startDateRange
        self._selectedExecutionDate = State(initialValue: selectedExecutionDate)
    }

    var body: some View {
        VStack(spacing: 20) {
            Text("Schedule execution of profile")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Text(feedProfile.profileName)
                .font(.headline)
            
            Divider()
            
            DatePicker(
                "Execution date",
                selection: $selectedExecutionDate,
                in: startDateRange...,
                displayedComponents: [.date, .hourAndMinute]
            )
            .datePickerStyle(.graphical)
            
            Toggle("Repeat daily", isOn: $repeatDaily)
                .padding(.horizontal)
            
            Button {
                createScheduleEntry()
            } label: {
                if isCreating {
                    ProgressView()
                } else {
                    Text("Create schedule entry")
                }
            }
            .buttonStyle(.borderedProminent)
            .disabled(isCreating)
            
            Spacer()
        }
        .padding()
        .alert("Creation Failed", isPresented: $showError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
    }
    
    // MARK: - Actions
    
    private func createScheduleEntry() {
        isCreating = true
        
        Task {
            do {
                try await FeedScheduleService.createEntry(
                    serverProfile: serverProfileData.serverProfileSelection,
                    feedProfile: feedProfile,
                    date: selectedExecutionDate,
                    isDaily: repeatDaily
                )
                
                await feedScheduleGetEntries.loadData()
                dismiss()
                
            } catch {
                errorMessage = "Could not create entry: \(error.localizedDescription)"
                showError = true
            }
            
            isCreating = false
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct FeedScheduleCreateNewEntry_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<PreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedScheduleCreateNewEntry - standard", state: PreviewState())
            ],
            configure: { state in
                FeedScheduleCreateNewEntryView<ServerProfileMockData, FeedScheduleEntriesMockData>(
                    feedProfile: state.mockProfile,
                    feedScheduleGetEntries: state.feedScheduleEntriesMockData,
                    startDateRange: .constant(state.fixedDate),
                    selectedExecutionDate: state.fixedDate
                )
                .environmentObject(state.serverProfileMockData)
            }
        )
    }
    
    @MainActor
    struct PreviewState {
        var mockProfile = FeedProfilesMockData.mock.feedProfileData[0]
        var feedScheduleEntriesMockData = FeedScheduleEntriesMockData()
        var serverProfileMockData = ServerProfileMockData()
        
        // FIX: Hardcoded date for snapshot stability
        let fixedDate: Date
        
        init() {
            var calendar = Calendar(identifier: .gregorian)
            calendar.timeZone = TimeZone(secondsFromGMT: 0)! // UTC
            
            var components = DateComponents()
            components.year = 2025
            components.month = 12
            components.day = 31
            components.hour = 13 // 1:00 PM
            components.minute = 0
            components.second = 0
            
            self.fixedDate = calendar.date(from: components) ?? Date()
        }
    }
}
#endif
