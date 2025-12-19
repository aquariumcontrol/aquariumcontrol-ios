//
//  FeedProfileModificationElementsView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI

struct FeedProfileModificationElementsView: View {
    @Binding var feedProfile: FeedProfile
    // We pass the display data so we can trigger chart updates on change
    @ObservedObject var feedProfileDisplayData: FeedProfileDisplayData
    
    // UI state for expanding sections (track 10 booleans)
    @State private var expandedPhases: [Bool] = Array(repeating: false, count: 10)

    var body: some View {
        VStack {
            // Loop through the phases dynamically
            ForEach(Array($feedProfile.phases.enumerated()), id: \.offset) { index, $phase in
                
                DisclosureGroup("Phase \(index + 1)", isExpanded: $expandedPhases[index]) {
                    VStack(spacing: 20) {
                        
                        // Sub-section: PAUSE
                        PhaseSubSection(
                            title: "Pause",
                            duration: $phase.pauseDuration,
                            skimmer: $phase.pauseSkimmer,
                            mp1: $phase.pauseMainPump1, mp2: $phase.pauseMainPump2,
                            ap1: $phase.pauseAuxPump1, ap2: $phase.pauseAuxPump2,
                            onUpdate: { feedProfileDisplayData.update(feedProfile: feedProfile) }
                        )
                        
                        Divider()
                        
                        // Sub-section: FEED
                        PhaseSubSection(
                            title: "Feed",
                            duration: $phase.feedDuration,
                            skimmer: $phase.feedSkimmer,
                            mp1: $phase.feedMainPump1, mp2: $phase.feedMainPump2,
                            ap1: $phase.feedAuxPump1, ap2: $phase.feedAuxPump2,
                            onUpdate: { feedProfileDisplayData.update(feedProfile: feedProfile) }
                        )
                    }
                    .padding(.vertical)
                }
                .padding(.horizontal)
            }
        }
    }
}

// Helper View for a Pause or Feed subsection
struct PhaseSubSection: View {
    let title: String
    @Binding var duration: Int
    @Binding var skimmer: Bool
    @Binding var mp1: Bool
    @Binding var mp2: Bool
    @Binding var ap1: Bool
    @Binding var ap2: Bool
    var onUpdate: () -> Void
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(title).font(.headline).padding(.bottom, 5)
            
            // Duration Input
            HStack {
                Text("Duration (s)")
                Spacer()
                TextField("Sec", value: $duration, format: .number)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 80)
                    .onChange(of: duration) { _ in onUpdate() }
            }
            
            // Toggles
            Group {
                Toggle("Skimmer", isOn: $skimmer)
                Toggle("Main Pump 1", isOn: $mp1)
                Toggle("Main Pump 2", isOn: $mp2)
                Toggle("Aux Pump 1", isOn: $ap1)
                Toggle("Aux Pump 2", isOn: $ap2)
            }
            .onChange(of: skimmer) { _ in onUpdate() } // Generic update trigger
            .onChange(of: mp1) { _ in onUpdate() }
            .onChange(of: mp2) { _ in onUpdate() }
            .onChange(of: ap1) { _ in onUpdate() }
            .onChange(of: ap2) { _ in onUpdate() }
        }
    }
}
