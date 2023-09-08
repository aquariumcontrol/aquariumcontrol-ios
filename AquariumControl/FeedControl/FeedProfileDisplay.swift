//
//  FeedProfileDisplay.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
//

import SwiftUI
import Charts

struct FeedProfileDisplay: View {
    var displayData: FeedProfileDisplayData
    
    var body: some View {
        VStack {
            Text("Feed profile: \(displayData.profileName)").font(.headline).bold()
            Chart {
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value("s", item.timestamp),
                        y: .value("ON", item.skimmerYVal),
                        series: .value("Skimmer", "A")
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value("s", item.timestamp),
                        y: .value("ON", item.mainPump1YVal),
                        series: .value("Main pump 1", "B")
                    )
                    .foregroundStyle(.orange)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value("s", item.timestamp),
                        y: .value("ON", item.mainPump2YVal),
                        series: .value("Main pump 2", "C")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value("s", item.timestamp),
                        y: .value("ON", item.auxPump1YVal),
                        series: .value("Aux pump 1", "D")
                    )
                    .foregroundStyle(.cyan)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value("s", item.timestamp),
                        y: .value("ON", item.auxPump2YVal),
                        series: .value("Aux pump 2", "E")
                    )
                    .foregroundStyle(.black)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.timeSampleData, id: \.timestamp) { item in
                    LineMark(
                        x: .value("s", item.timestamp),
                        y: .value("ON", item.feederYVal),
                        series: .value("Feeder", "F")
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
                        Text("\((intValue % 2) > 0 ? "ON" : "OFF")")
                     }
                }
            }
            .chartYAxisLabel("Switch state")
            .chartForegroundStyleScale(["Skimmer": Color.green, "Main pump 1": Color.orange, "Main pump 2": Color.blue, "Aux. pump 1": Color.cyan, "Aux. pump 2": Color.black, "Feeder": Color.red])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
    }
}

struct FeedProfileDisplay_Previews: PreviewProvider {
    static var previews: some View {
        FeedProfileDisplay(displayData: FeedProfileDisplayData(feedProfile: FeedProfile(feedStringProfile: FeedStringProfile(ProfileID: "99", ProfileName: "Preview", Pause01Duration: "1", Pause01Skimmer: "ON", Pause01MPmp1: "OFF", Pause01MPmp2: "OFF", Pause01APmp1: "OFF", Pause01APmp2: "OFF", Feed01Duration: "OFF", Feed01Skimmer: "OFF", Feed01MPmp1: "OFF", Feed01MPmp2: "OFF", Feed01APmp1: "OFF", Feed01APmp2: "OFF", Pause02Duration: "OFF", Pause02Skimmer: "OFF", Pause02MPmp1: "OFF", Pause02MPmp2: "OFF", Pause02APmp1: "OFF", Pause02APmp2: "OFF", Feed02Duration: "OFF", Feed02Skimmer: "OFF", Feed02MPmp1: "OFF", Feed02MPmp2: "OFF", Feed02APmp1: "OFF", Feed02APmp2: "OFF", Pause03Duration: "OFF", Pause03Skimmer: "OFF", Pause03MPmp1: "OFF", Pause03MPmp2: "OFF", Pause03APmp1: "OFF", Pause03APmp2: "OFF", Feed03Duration: "OFF", Feed03Skimmer: "OFF", Feed03MPmp1: "OFF", Feed03MPmp2: "OFF", Feed03APmp1: "OFF", Feed03APmp2: "OFF", Pause04Duration: "OFF", Pause04Skimmer: "OFF", Pause04MPmp1: "OFF", Pause04MPmp2: "OFF", Pause04APmp1: "OFF", Pause04APmp2: "OFF", Feed04Duration: "OFF", Feed04Skimmer: "OFF", Feed04MPmp1: "OFF", Feed04MPmp2: "OFF", Feed04APmp1: "OFF", Feed04APmp2: "OFF", Pause05Duration: "OFF", Pause05Skimmer: "OFF", Pause05MPmp1: "OFF", Pause05MPmp2: "OFF", Pause05APmp1: "OFF", Pause05APmp2: "OFF", Feed05Duration: "OFF", Feed05Skimmer: "OFF", Feed05MPmp1: "OFF", Feed05MPmp2: "OFF", Feed05APmp1: "OFF", Feed05APmp2: "OFF", Pause06Duration: "OFF", Pause06Skimmer: "OFF", Pause06MPmp1: "OFF", Pause06MPmp2: "OFF", Pause06APmp1: "OFF", Pause06APmp2: "OFF", Feed06Duration: "OFF", Feed06Skimmer: "OFF", Feed06MPmp1: "OFF", Feed06MPmp2: "OFF", Feed06APmp1: "OFF", Feed06APmp2: "OFF", Pause07Duration: "OFF", Pause07Skimmer: "OFF", Pause07MPmp1: "OFF", Pause07MPmp2: "OFF", Pause07APmp1: "OFF", Pause07APmp2: "OFF", Feed07Duration: "OFF", Feed07Skimmer: "OFF", Feed07MPmp1: "OFF", Feed07MPmp2: "OFF", Feed07APmp1: "OFF", Feed07APmp2: "OFF", Pause08Duration: "OFF", Pause08Skimmer: "OFF", Pause08MPmp1: "OFF", Pause08MPmp2: "OFF", Pause08APmp1: "OFF", Pause08APmp2: "OFF", Feed08Duration: "OFF", Feed08Skimmer: "OFF", Feed08MPmp1: "OFF", Feed08MPmp2: "OFF", Feed08APmp1: "OFF", Feed08APmp2: "OFF", Pause09Duration: "OFF", Pause09Skimmer: "OFF", Pause09MPmp1: "OFF", Pause09MPmp2: "OFF", Pause09APmp1: "OFF", Pause09APmp2: "OFF", Feed09Duration: "OFF", Feed09Skimmer: "OFF", Feed09MPmp1: "OFF", Feed09MPmp2: "OFF", Feed09APmp1: "OFF", Feed09APmp2: "OFF", Pause10Duration: "OFF", Pause10Skimmer: "OFF", Pause10MPmp1: "OFF", Pause10MPmp2: "OFF", Pause10APmp1: "OFF", Pause10APmp2: "OFF", Feed10Duration: "OFF", Feed10Skimmer: "OFF", Feed10MPmp1: "OFF", Feed10MPmp2: "OFF", Feed10APmp1: "OFF", Feed10APmp2: "OFF"))))
    }
}
