//
//  TimeDataSeriesMainTankLevelChartView.swift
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

/// A view that displays a chart of the main tank level switch position over time.
struct TimeDataSeriesMainTankLevelChartView: View {
    /// The data series to display in the chart.
    var displayData: TimeDataSeries
    
    /// The body of the view.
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

/// Previews for `TimeDataSeriesMainTankLevelChartView`.
struct TimeDataSeriesMainTankLevelChart_Previews: PreviewProvider {
    /// The previews for the chart.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for the chart previews.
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
