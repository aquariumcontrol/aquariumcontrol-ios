//
//  ScheduleItemView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 18.12.25.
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
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import SwiftUI
import SharedAquariumControl

/// A view that displays and edits a schedule item (Helper View to reduce duplication).
struct ScheduleItemView: View {
    /// The title of the schedule item.
    let title: String
    /// The data for the schedule item.
    @Binding var data: ScheduleUiData
    
    /// The content and layout of the view.
    var body: some View {
        VStack {
            Text(title).font(.headline)
            RangedTimeSliderView(sliderStartTime: $data.startTime, sliderStopTime: $data.stopTime)
                .frame(height: 60)
                .padding(.vertical, 10)
            HStack {
                Spacer() // Pushes everything inside the HStack to the right
                Toggle("Activate limitation", isOn: $data.isActive)
                    .fixedSize() // Ensures the toggle only takes up required space
            }
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(10)
    }
}

#if DEBUG
import PreviewSnapshots

@MainActor
/// Previews for the `ScheduleItemView`.
struct ScheduleItem_Previews: PreviewProvider {
    /// The previews for the view.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// Snapshots for the previews.
    @MainActor static var snapshots: PreviewSnapshots<ScheduleUiData> {
        // Timezone-independent definition using the project's default UTC formatter
        let fixedStartTime = DateFormatter.defaultDisplayFormatter.date(from: "2025-12-31 10:00:00") ?? Date()
        let fixedStopTime = DateFormatter.defaultDisplayFormatter.date(from: "2025-12-31 18:00:00") ?? Date()

        return PreviewSnapshots(

            configurations: [
                .init(
                    name: "ScheduleItem - Active",
                    state: ScheduleUiData(
                        scheduleType: SharedAquariumControl.ScheduleType.balling,
                        startTime: fixedStartTime,
                        stopTime: fixedStopTime,
                        isActive: true
                    )
                ),
                .init(
                    name: "ScheduleItem - Inactive",
                    state: ScheduleUiData(
                        scheduleType: SharedAquariumControl.ScheduleType.balling,
                        startTime: fixedStartTime,
                        stopTime: fixedStopTime,
                        isActive: false
                    )
                )
            ],
            configure: { state in
                PreviewWrapper(data: state)
            }
        )
    }
    
    /// A wrapper view for the previews to manage state.
    struct PreviewWrapper: View {
        /// The data for the preview.
        @State var data: ScheduleUiData
        
        /// Initializes the preview wrapper with the given data.
        /// - Parameter data: The initial data for the preview.
        init(data: ScheduleUiData) {
            _data = State(initialValue: data)
        }

        /// The content and layout of the preview wrapper.
        var body: some View {
            ScheduleItemView(title: "Sample Limitation", data: $data)
        }
    }
}
#endif
