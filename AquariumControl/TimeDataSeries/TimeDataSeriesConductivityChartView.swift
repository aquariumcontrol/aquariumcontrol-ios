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
                rawSeries
                filteredSeries
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYScale(domain: displayData.conductivityYScale)
            .chartYAxisLabel("µS/cm")
            .chartForegroundStyleScale([
                displayData.conductivityDataSeriesName: Color.red,
                displayData.conductivityFilteredDataSeriesName: Color.blue,
            ])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }

    // MARK: - Sub-Expressions for Chart Content
    
    @ChartContentBuilder
    private var rawSeries: some ChartContent {
        ForEach(displayData.conductivityDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.conductivityDataSeriesXUnit, item.date),
                y: .value(displayData.conductivityDataSeriesYUnit, item.conductivity),
                series: .value(displayData.conductivityDataSeriesName, "A")
            )
            .foregroundStyle(by: .value("Series", displayData.conductivityDataSeriesName))
            .interpolationMethod(.cardinal)
        }
    }

    @ChartContentBuilder
    private var filteredSeries: some ChartContent {
        ForEach(displayData.conductivityFilteredDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.conductivityDataSeriesXUnit, item.date),
                y: .value(displayData.conductivityDataSeriesYUnit, item.conductivity),
                series: .value(displayData.conductivityFilteredDataSeriesName, "B")
            )
            .foregroundStyle(by: .value("Series", displayData.conductivityFilteredDataSeriesName))
            .interpolationMethod(.cardinal)
        }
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
