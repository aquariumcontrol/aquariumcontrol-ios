//
//  TimeDataSeriespHChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct TimeDataSeriespHChartView: View {
    var displayData: TimeDataSeries

    var body: some View {
        VStack {
            Text("pH").font(.headline).bold()
            
            Chart {
                rawPHSeries
                filteredPHSeries
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { _ in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYScale(domain: displayData.pHYScale)
            .chartForegroundStyleScale([
                displayData.pHDataSeriesName: Color.red,
                displayData.pHFilteredDataSeriesName: Color.blue
            ])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }

    // MARK: - Extracted Chart Content
    
    @ChartContentBuilder
    private var rawPHSeries: some ChartContent {
        ForEach(displayData.pHDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.pHDataSeriesXUnit, item.date),
                y: .value(displayData.pHDataSeriesYUnit, item.pH),
                series: .value(displayData.pHDataSeriesName, "A")
            )
            .foregroundStyle(by: .value("Series", displayData.pHDataSeriesName))
            .interpolationMethod(.cardinal)
        }
    }

    @ChartContentBuilder
    private var filteredPHSeries: some ChartContent {
        ForEach(displayData.pHFilteredDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.pHFilteredDataSeriesXUnit, item.date),
                y: .value(displayData.pHFilteredDataSeriesYUnit, item.pH),
                series: .value(displayData.pHFilteredDataSeriesName, "B")
            )
            .foregroundStyle(by: .value("Series", displayData.pHFilteredDataSeriesName))
            .interpolationMethod(.cardinal)
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct TimeDataSeriespHChart_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<TimeDataSeriesMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TimeDataSeriespHView - standard", state: TimeDataSeriesMockData())
            ],
            configure: { state in
                TimeDataSeriespHChartView(displayData: state.displayData)
            }
        )
    }
}
#endif
