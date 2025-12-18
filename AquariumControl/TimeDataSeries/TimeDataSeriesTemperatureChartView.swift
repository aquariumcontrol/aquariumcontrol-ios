//
//  TimeDataSeriesTemperatureChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesTemperatureChartView: View {
    var displayData: TimeDataSeries

    var body: some View {
        VStack {
            Text("Temperature").font(.headline).bold()
            
            Chart {
                // We split the chart content into a separate function to help the compiler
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
