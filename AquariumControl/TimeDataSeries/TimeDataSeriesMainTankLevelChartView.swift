//
//  TimeDataSeriesMainTankLevelChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesMainTankLevelChartView: View {
    var displayData: TimeDataSeries
    
    var body: some View {
        VStack {
            Text(displayData.mainTankLevelSwitchPositionDataSeriesName).font(.headline).bold()
            
            Chart {
                ForEach(displayData.mainTankLevelSwitchPositionDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.mainTankLevelSwitchPositionDataSeriesXUnit, item.date),
                        y: .value(displayData.mainTankLevelSwitchPositionDataSeriesYUnit, item.isOn),
                        series: .value(displayData.mainTankLevelSwitchPositionDataSeriesName, "A")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.stepCenter)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { _ in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYAxis {
                AxisMarks(values: .stride(by: 1)) { value in
                    AxisGridLine()
                    if let intValue = value.as(Int.self) {
                        AxisValueLabel {
                            Text(intValue == 1 ? "HIGH" : "LOW")
                        }
                    }
                }
            }
            .chartYAxisLabel("State")
            .chartForegroundStyleScale([displayData.mainTankLevelSwitchPositionDataSeriesName: Color.blue])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct TimeDataSeriesMainTankLevelChart_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<TimeDataSeriesMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TimeDataSeriesMainTankLevelView - standard", state: TimeDataSeriesMockData())
            ],
            configure: { state in
                TimeDataSeriesMainTankLevelChartView(displayData: state.displayData)
            }
        )
    }
}
#endif
