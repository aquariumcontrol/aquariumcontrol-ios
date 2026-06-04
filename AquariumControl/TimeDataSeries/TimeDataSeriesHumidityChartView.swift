//
//  TimeDataSeriesHumidityChartView.swift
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

/// The `TimeDataSeriesHumidityChartView` struct.
struct TimeDataSeriesHumidityChartView: View {
    /// The `displayData` property.
    var displayData: TimeDataSeries
    
    /// The `body` property.
    var body: some View {
        VStack {
            Text(displayData.humidityDataSeriesName).font(.headline).bold()
            
            Chart {
                ForEach(displayData.humidityDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.humidityDataSeriesXUnit, item.date),
                        y: .value(displayData.humidityDataSeriesYUnit, item.humidity),
                        series: .value(displayData.humidityDataSeriesName, "A")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.cardinal)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { _ in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYAxisLabel("Percent")
            .chartForegroundStyleScale([displayData.humidityDataSeriesName: Color.blue])
            .chartLegend(.visible)
            .chartYScale(domain: displayData.humidityYScale)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// The `TimeDataSeriesHumidityChart_Previews` struct.
struct TimeDataSeriesHumidityChart_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<TimeDataSeriesMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TimeDataSeriesHumidityView - standard", state: TimeDataSeriesMockData())
            ],
            configure: { state in
                TimeDataSeriesHumidityChartView(displayData: state.displayData)
            }
        )
    }
}
#endif
