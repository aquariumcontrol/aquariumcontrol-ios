//
//  TimeDataSeriesConductivityChartView.swift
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

/// The `TimeDataSeriesConductivityChartView` struct.
struct TimeDataSeriesConductivityChartView: View {
    /// The `displayData` property.
    var displayData: TimeDataSeries
    
    /// The `body` property.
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
    /// The `rawSeries` property.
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
    /// The `filteredSeries` property.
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

/// The `TimeDataSeriesConductivityChart_Previews` struct.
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
