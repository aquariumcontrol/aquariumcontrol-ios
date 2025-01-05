//
//  FeedProfileDisplayChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct FeedProfileChartView: View {
    @ObservedObject var displayData: FeedProfileDisplayData
    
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
                AxisMarks(values: .stride(by: .second, count: 10)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.minute().second(), orientation: .verticalReversed)
                }
            }
            .chartYAxis {
                AxisMarks(values: .stride(by: 1)) { value in
                    AxisGridLine()
                    let intValue = value.as(Int.self)!
                    AxisValueLabel {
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

struct FeedProfileChart_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<FeedProfileDisplayData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "FeedProfileChart - standard", state: FeedProfileDisplayData(feedProfile: FeedProfileMockData()))
            ],
            configure: { state in
                FeedProfileChartView(displayData: state)
            }
        )
    }
}
#endif
