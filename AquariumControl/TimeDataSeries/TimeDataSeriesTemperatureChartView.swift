//
//  TimeDataSeriesTemperatureChartView.swift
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

/// The `TimeDataSeriesTemperatureChartView` struct.
struct TimeDataSeriesTemperatureChartView: View {
    /// The `displayData` property.
    var displayData: TimeDataSeries

    /// The `body` property.
    var body: some View {
        VStack {
            Text("Temperature").font(.headline).bold()
            
            Chart {
                // split the chart content into a separate function to help the compiler
                temperatureContent
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYAxisLabel("°C")
            .chartForegroundStyleScale([
                displayData.temperatureDataSeriesName: Color.red,
                displayData.temperatureFilteredDataSeriesName: Color.blue,
                displayData.ambientTemperatureDataSeriesName: Color.green
            ])
            .chartLegend(.visible)
            .chartYScale(domain: displayData.temperatureYScale)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }
    
    // MARK: - Sub-expressions
    // Breaking the chart content out enables the compiler to check it separately.
    @ChartContentBuilder
    /// The `temperatureContent` property.
    private var temperatureContent: some ChartContent {
        // Series A: Raw Temp (Red)
        ForEach(displayData.temperatureDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.temperatureDataSeriesXUnit, item.date),
                y: .value(displayData.temperatureDataSeriesYUnit, item.temperature),
                series: .value(displayData.temperatureDataSeriesName, "A")
            )
            .foregroundStyle(.red)
            .interpolationMethod(.cardinal)
        }
        
        // Series B: Filtered Temp (Blue)
        ForEach(displayData.temperatureFilteredDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.temperatureDataSeriesXUnit, item.date),
                y: .value(displayData.temperatureDataSeriesYUnit, item.temperature),
                series: .value(displayData.temperatureFilteredDataSeriesName, "B")
            )
            .foregroundStyle(.blue)
            .interpolationMethod(.cardinal)
        }
        
        // Series C: Ambient Temp (Green)
        ForEach(displayData.ambientTemperatureDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.temperatureDataSeriesXUnit, item.date),
                y: .value(displayData.temperatureDataSeriesYUnit, item.temperature),
                series: .value(displayData.ambientTemperatureDataSeriesName, "C")
            )
            .foregroundStyle(.green)
            .interpolationMethod(.cardinal)
        }
    }
}
#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// The `TimeDataSeriesTemperatureChart_Previews` struct.
struct TimeDataSeriesTemperatureChart_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<TimeDataSeriesMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TimeDataSeriesTemperatureView - standard", state: TimeDataSeriesMockData())
            ],
            configure: { state in
                TimeDataSeriesTemperatureChartView(displayData: state.displayData)
            }
        )
    }
}
#endif
