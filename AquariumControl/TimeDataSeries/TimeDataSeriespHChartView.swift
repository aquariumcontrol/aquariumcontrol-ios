//
//  TimeDataSeriespHChartView.swift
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

/// The `TimeDataSeriespHChartView` struct.
struct TimeDataSeriespHChartView: View {
    /// The `displayData` property.
    var displayData: TimeDataSeries

    /// The `body` property.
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
    /// The `rawPHSeries` property.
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
    /// The `filteredPHSeries` property.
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

/// The `TimeDataSeriespHChart_Previews` struct.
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
