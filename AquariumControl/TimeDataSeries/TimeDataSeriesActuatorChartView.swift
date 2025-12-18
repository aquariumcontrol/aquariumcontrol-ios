//
//  TimeDataSeriesActuatorChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesActuatorChartView: View {
    var displayData: TimeDataSeries
    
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
