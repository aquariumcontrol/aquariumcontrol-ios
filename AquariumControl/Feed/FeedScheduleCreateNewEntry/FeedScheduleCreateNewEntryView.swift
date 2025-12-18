//
//  FeedScheduleCreateNewEntryView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
//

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
                // 1. Call Service
                try await FeedScheduleService.createEntry(
                    serverProfile: serverProfileData.serverProfileSelection,
                    feedProfile: feedProfile,
                    date: selectedExecutionDate,
                    isDaily: repeatDaily
                )
                
                // 2. Refresh Data
                // Assuming ViewModelFeedScheduleData has a loadData() method similar to other providers
                await feedScheduleGetEntries.loadData()
                
                // 3. Dismiss on success
                dismiss()
                
            } catch {
                errorMessage = "Could not create entry: \(error.localizedDescription)"
                showError = true
            }
            
            isCreating = false
        }
    }
}
