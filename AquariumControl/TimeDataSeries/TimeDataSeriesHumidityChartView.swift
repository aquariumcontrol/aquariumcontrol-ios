//
//  TimeDataSeriesHumidityChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesHumidityChartView: View {
    var displayData: TimeDataSeries
    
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
