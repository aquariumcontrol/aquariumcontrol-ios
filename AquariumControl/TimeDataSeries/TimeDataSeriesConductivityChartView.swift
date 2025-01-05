//
//  TimeDataSeriesConductivityChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesConductivityChartView: View {
    var displayData: TimeDataSeries
    
    var body: some View {
        VStack {
            Text("Conductivity").font(.headline).bold()
            Chart {
                ForEach(displayData.conductivityDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.conductivityDataSeriesXUnit, item.date),
                        y: .value(displayData.conductivityDataSeriesYUnit, item.conductivity),
                        series: .value(displayData.conductivityDataSeriesName, "A")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.conductivityFilteredDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.conductivityFilteredDataSeriesXUnit, item.date),
                        y: .value(displayData.conductivityFilteredDataSeriesYUnit, item.conductivity),
                        series: .value(displayData.conductivityFilteredDataSeriesName, "B")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.conductivityFilteredCompensatedDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.conductivityFilteredCompensatedDataSeriesXUnit, item.date),
                        y: .value(displayData.conductivityFilteredCompensatedDataSeriesYUnit, item.conductivity),
                        series: .value(displayData.conductivityFilteredCompensatedDataSeriesName, "C")
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.cardinal)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYScale(domain: displayData.conductivityYScale)
            .chartYAxisLabel("uS/cm")
            .chartForegroundStyleScale(
                [
                    displayData.conductivityDataSeriesName: Color.red,
                    displayData.conductivityFilteredDataSeriesName: Color.blue,
                    displayData.conductivityFilteredCompensatedDataSeriesName: Color.green
                ]
            )
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        } .border(.primary)
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct TimeDataSeriesConductivityChart_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<TimeDataSeriesMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TimeDataSeriesConductivityView - standard", state: TimeDataSeriesMockData())
            ],
            configure: { state in
                TimeDataSeriesConductivityChartView(displayData: state.displayData)
            }
        )
    }
}
#endif
