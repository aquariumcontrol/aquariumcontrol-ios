//
//  TimeDataSeriesActuatorChartView.swift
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

/// The `TimeDataSeriesActuatorChartView` struct.
struct TimeDataSeriesActuatorChartView: View {
    /// The `displayData` property.
    var displayData: TimeDataSeries
    
    /// The `body` property.
    var body: some View {
        VStack {
            Text("Actuators").font(.headline).bold()
            Chart {
                ventilationSeries
                heaterSeries
                refillSeries
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYAxisLabel("ON")
            .chartForegroundStyleScale([
                displayData.surfaceVentilationDataSeriesName: Color.blue,
                displayData.heaterDataSeriesName: Color.red,
                displayData.refillInProgressDataSeriesName: Color.green
            ])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }

    // MARK: - Sub-Expressions for Chart Content

    @ChartContentBuilder
    /// The `ventilationSeries` property.
    private var ventilationSeries: some ChartContent {
        ForEach(displayData.surfaceVentilationDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.surfaceVentilationDataSeriesXUnit, item.date),
                y: .value(displayData.surfaceVentilationDataSeriesYUnit, item.isOn),
                series: .value(displayData.surfaceVentilationDataSeriesName, "A")
            )
            .foregroundStyle(by: .value("Actuator", displayData.surfaceVentilationDataSeriesName))
            .interpolationMethod(.stepCenter)
        }
    }

    @ChartContentBuilder
    /// The `heaterSeries` property.
    private var heaterSeries: some ChartContent {
        ForEach(displayData.heaterDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.heaterDataSeriesXUnit, item.date),
                y: .value(displayData.heaterDataSeriesYUnit, item.isOn),
                series: .value(displayData.heaterDataSeriesName, "B")
            )
            .foregroundStyle(by: .value("Actuator", displayData.heaterDataSeriesName))
            .interpolationMethod(.stepCenter)
        }
    }

    @ChartContentBuilder
    /// The `refillSeries` property.
    private var refillSeries: some ChartContent {
        ForEach(displayData.refillInProgressDataSeries, id: \.date) { item in
            LineMark(
                x: .value(displayData.refillInProgressDataSeriesXUnit, item.date),
                y: .value(displayData.refillInProgressDataSeriesYUnit, item.isOn),
                series: .value(displayData.refillInProgressDataSeriesName, "C")
            )
            .foregroundStyle(by: .value("Actuator", displayData.refillInProgressDataSeriesName))
            .interpolationMethod(.stepCenter)
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// The `TimeDataSeriesActuatorChart_Previews` struct.
struct TimeDataSeriesActuatorChart_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<TimeDataSeriesMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TimeDataSeriesActuatorView - standard", state: TimeDataSeriesMockData())
            ],
            configure: { state in
                TimeDataSeriesActuatorChartView(displayData: state.displayData)
            }
        )
    }
}
#endif
