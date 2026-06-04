//
//  FeedProfileModificationElementsView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 02.10.23.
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

/// A view for modifying the elements of a feed profile.
struct FeedProfileModificationElementsView: View {
    /// A binding to the feed profile container being modified.
    @Binding var feedProfile: FeedProfileContainer
    /// The display data for the feed profile, used to trigger chart updates on change.
    var feedProfileDisplayData: FeedProfileDisplayData
    
    /// UI state for tracking which phase sections are expanded.
    @State private var expandedPhases: [Bool] = Array(repeating: false, count: 10)

    /// The main view content.
    var body: some View {
        VStack {
            // Loop through the phases dynamically
            ForEach(Array($feedProfile.phases.enumerated()), id: \.offset) { index, $phase in
                
                DisclosureGroup("Phase \(index + 1)", isExpanded: $expandedPhases[index]) {
                    VStack(spacing: 20) {
                        
                        // Sub-section: PAUSE
                        FeedProfileElementsPhaseSubSectionPhaseSubSection(
                            title: "Pause",
                            duration: $phase.pauseDuration,
                            skimmer: $phase.pauseSkimmer,
                            mp1: $phase.pauseMainPump1, mp2: $phase.pauseMainPump2,
                            ap1: $phase.pauseAuxPump1, ap2: $phase.pauseAuxPump2,
                            onUpdate: { feedProfileDisplayData.update(feedProfile: feedProfile) }
                        )
                        
                        Divider()
                        
                        // Sub-section: FEED
                        FeedProfileElementsPhaseSubSectionPhaseSubSection(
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

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct FeedProfileModificationElements_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    @MainActor
    static var snapshots: PreviewSnapshots<FeedProfileContainer> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "ModificationElements - Multi-Phase",
                    state: FeedProfilesMockData.mock.feedProfileData[0]
                )
            ],
            configure: { profile in
                PreviewWrapper(profile: profile)
            }
        )
    }
    
    struct PreviewWrapper: View {
        @State var profile: FeedProfileContainer
        
        var body: some View {
            // initialized with the current profile state
            let displayData = FeedProfileDisplayData(feedProfile: profile)
            
            List {
                FeedProfileModificationElementsView(
                    feedProfile: $profile,
                    feedProfileDisplayData: displayData
                )
            }
            .listStyle(.grouped)
        }
    }
}
#endif
