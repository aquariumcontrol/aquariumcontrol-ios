//
//  ScheduleItemView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.12.25.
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

// Helper View to reduce duplication
struct ScheduleItemView: View {
    let title: String
    @Binding var data: ScheduleData
    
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

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct ScheduleItem_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<ScheduleData> {
        var calendar = Calendar(identifier: .gregorian)
                calendar.timeZone = TimeZone(secondsFromGMT: 0)!
                
        var components = DateComponents()
        components.year = 2025
        components.month = 12
        components.day = 31
        
        let referenceDay = calendar.date(from: components) ?? Date()
        
        // Define fixed start/stop times within that day
        let fixedStartTime = calendar.date(bySettingHour: 10, minute: 0, second: 0, of: referenceDay) ?? referenceDay
        let fixedStopTime = calendar.date(bySettingHour: 18, minute: 0, second: 0, of: referenceDay) ?? referenceDay

        return PreviewSnapshots(
            configurations: [
                .init(
                    name: "ScheduleItem - Active",
                    state: ScheduleData(
                        scheduleType: ScheduleType.balling,
                        startTime: fixedStartTime,
                        stopTime: fixedStopTime,
                        isActive: true
                    )
                ),
                .init(
                    name: "ScheduleItem - Inactive",
                    state: ScheduleData(
                        scheduleType: ScheduleType.balling,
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
    
    // Internal wrapper to bridge the Snapshot state to a SwiftUI Binding
    struct PreviewWrapper: View {
        @State var data: ScheduleData
        var body: some View {
            ScheduleItemView(title: "Sample Limitation", data: $data)
        }
    }
}
#endif
