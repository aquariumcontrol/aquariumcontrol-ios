//
//  FeedProfileDisplayChartView.swift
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
import Charts

struct FeedProfileChartView: View {
    @ObservedObject var displayData: FeedProfileDisplayData
    
    // Helper to identify the exact moments phases change
    private var phaseChangeDates: [Date] {
        guard let firstSample = displayData.timeSampleData.first,
              let lastSample = displayData.timeSampleData.last else { return [] }
        
        // Feeding phase starts when the feeder (Red line) turns ON
        // Odd values represent 'ON'
        let feedingStartSample = displayData.timeSampleData.first { sample in
            (Int(sample.feederYVal) % 2) != 0
        }
        
        // Return Start of Pause, Start of Feeding, and the end of the profile
        var dates = [firstSample.timestamp, lastSample.timestamp]
        if let feedingDate = feedingStartSample?.timestamp {
            dates.append(feedingDate)
        }
        
        return dates.sorted()
    }
    
    // Helper to name the points on the X-axis
    private func getPhaseLabel(for date: Date) -> String {
        guard let first = phaseChangeDates.first,
              let last = phaseChangeDates.last else { return "" }
        
        if date == first { return "Pause Start" }
        if date == last { return "Profile End" }
        return "Feeding Start"
    }
    
    var body: some View {
        VStack {
            Text("Feed profile: \(displayData.profileName)").font(.headline).bold()
            Chart {
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.skimmerYVal),
                        series: .value(FeedDevLabel.Skimmer.rawValue, "A")
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.mainPump1YVal),
                        series: .value(FeedDevLabel.MainPump1.rawValue, "B")
                    )
                    .foregroundStyle(.orange)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.mainPump2YVal),
                        series: .value(FeedDevLabel.MainPump2.rawValue, "C")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.auxPump1YVal),
                        series: .value(FeedDevLabel.AuxPump1.rawValue, "D")
                    )
                    .foregroundStyle(.cyan)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.auxPump2YVal),
                        series: .value(FeedDevLabel.AuxPump2.rawValue, "E")
                    )
                    .foregroundStyle(.gray)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value(FeedDevLabel.Seconds.rawValue, item.timestamp),
                        y: .value(FeedDevLabel.On.rawValue, item.feederYVal),
                        series: .value(FeedDevLabel.Feeder.rawValue, "F")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.stepCenter)
                }
            }
            .chartXAxis {
                // Only show labels at phase transition dates
                AxisMarks(values: phaseChangeDates) { value in
                    AxisGridLine(stroke: StrokeStyle(lineWidth: 1, dash: [2]))
                    if let date = value.as(Date.self) {
                        AxisValueLabel(anchor: .top, collisionResolution: .disabled) {
                            VStack(alignment: .leading) {
                                Text(date, format: .dateTime.minute().second())
                                    .fontWeight(.bold)
                                Text(getPhaseLabel(for: date))
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .chartYAxis {
                AxisMarks(values: .stride(by: 1)) { value in
                    AxisGridLine()
                    let intValue = value.as(Int.self)!
                    AxisValueLabel {
                        // Your existing logic for alternating ON/OFF labels
                        Text("\((intValue % 2) > 0 ? FeedDevLabel.On.rawValue : FeedDevLabel.Off.rawValue)")
                     }
                }
            }
            .chartYAxisLabel("Switch state")
            .chartForegroundStyleScale([FeedDevLabel.Skimmer.rawValue: Color.green, FeedDevLabel.MainPump1.rawValue: Color.orange, FeedDevLabel.MainPump2.rawValue: Color.blue, FeedDevLabel.AuxPump1.rawValue: Color.cyan, FeedDevLabel.AuxPump2.rawValue: Color.gray, FeedDevLabel.Feeder.rawValue: Color.red])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

@MainActor
struct FeedProfileChart_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedProfileDisplayData> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "FeedProfileChart - standard",
                    state: FeedProfileDisplayData(feedProfile: FeedProfilesMockData.mock.feedProfileData[0])
                )
            ],
            configure: { state in
                FeedProfileChartView(displayData: state)
            }
        )
    }
}
#endif
