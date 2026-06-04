//
//  FeedProfileElementsPhaseSubSectionView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 21.12.25.
//

/*
 * Copyright 2026 Uwe Martin
 * 
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in this Software without restriction, including without limitation the rights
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

/// A helper View representing a subsection for a Pause or Feed phase.
struct FeedProfileElementsPhaseSubSectionPhaseSubSection: View {
    /// The title of the subsection.
    let title: String
    /// The duration of the phase.
    @Binding var duration: Double
    /// A Boolean value indicating whether the skimmer is active.
    @Binding var skimmer: Bool
    /// A Boolean value indicating whether main pump 1 is active.
    @Binding var mp1: Bool
    /// A Boolean value indicating whether main pump 2 is active.
    @Binding var mp2: Bool
    /// A Boolean value indicating whether auxiliary pump 1 is active.
    @Binding var ap1: Bool
    /// A Boolean value indicating whether auxiliary pump 2 is active.
    @Binding var ap2: Bool
    /// Action triggered when any input value changes.
    var onUpdate: () -> Void
    
    /// The body of the view.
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
                    .onChange(of: duration) { onUpdate() }
            }
            
            // Toggles
            Group {
                Toggle("Skimmer", isOn: $skimmer)
                Toggle("Main Pump 1", isOn: $mp1)
                Toggle("Main Pump 2", isOn: $mp2)
                Toggle("Aux Pump 1", isOn: $ap1)
                Toggle("Aux Pump 2", isOn: $ap2)
            }
            .onChange(of: skimmer) { onUpdate() } // Generic update trigger
            .onChange(of: mp1) { onUpdate() }
            .onChange(of: mp2) { onUpdate() }
            .onChange(of: ap1) { onUpdate() }
            .onChange(of: ap2) { onUpdate() }
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// A preview provider for the phase subsection view.
@MainActor
struct FeedProfileElementsPhaseSubSection_Previews: PreviewProvider {
    /// The previews.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for the preview.
    static var snapshots: PreviewSnapshots<PhaseStateMock> {
        PreviewSnapshots(
            configurations: [
                .init(name: "SubSection - Pause (Initial)", state: PhaseStateMock(title: "Pause", duration: 60)),
                .init(name: "SubSection - Feed (Active)", state: PhaseStateMock(title: "Feed", duration: 120, active: true))
            ],
            configure: { state in
                PreviewWrapper(mock: state)
            }
        )
    }
    
    /// A mock state representing the phase configuration.
    struct PhaseStateMock {
        /// The title of the phase.
        let title: String
        /// The duration of the phase.
        var duration: Double
        /// A Boolean value indicating whether the skimmer is active.
        var skimmer: Bool = false
        /// A Boolean value indicating whether main pump 1 is active.
        var mp1: Bool = false
        /// A Boolean value indicating whether main pump 2 is active.
        var mp2: Bool = false
        /// A Boolean value indicating whether auxiliary pump 1 is active.
        var ap1: Bool = false
        /// A Boolean value indicating whether auxiliary pump 2 is active.
        var ap2: Bool = false
        
        /// Initializes a new mock state.
        ///
        /// - Parameters:
        ///   - title: The title of the phase.
        ///   - duration: The duration of the phase.
        ///   - active: A Boolean value indicating whether the phase actuators are active.
        init(title: String, duration: Double, active: Bool = false) {
            self.title = title
            self.duration = duration
            if active {
                skimmer = true; mp1 = true; mp2 = true; ap1 = true; ap2 = true
            }
        }
    }
    
    /// A wrapper view for rendering the preview.
    struct PreviewWrapper: View {
        /// The mock state used by the wrapper.
        @State var mock: PhaseStateMock
        
        /// The body of the wrapper view.
        var body: some View {
            // Note: Using the exact struct name from your file
            FeedProfileElementsPhaseSubSectionPhaseSubSection(
                title: mock.title,
                duration: $mock.duration,
                skimmer: $mock.skimmer,
                mp1: $mock.mp1, mp2: $mock.mp2,
                ap1: $mock.ap1, ap2: $mock.ap2,
                onUpdate: { print("Update triggered") }
            )
            .padding()
            .background(Color(UIColor.secondarySystemBackground))
        }
    }
}
#endif
