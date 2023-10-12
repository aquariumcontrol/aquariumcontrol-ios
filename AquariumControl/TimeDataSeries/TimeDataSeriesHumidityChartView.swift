//
//  TimeDataSeriesHumidityChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesHumidityChartView: View {
    var displayData : TimeDataSeries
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
                AxisMarks(values: .stride(by: .hour, count: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYAxisLabel("%")
            .chartForegroundStyleScale([displayData.humidityDataSeriesName: Color.blue])
            .chartLegend(.visible)
            .frame(height: 300)
            .chartYScale(domain: displayData.humidityYScale)
            .padding()
        }
        .border(.primary)
    }
}

struct TimeDataSeriesHumidityChartView_Previews: PreviewProvider {
    static var previews: some View {
        let timeDataSeries = TimeDataSeriesMockData()
        TimeDataSeriesHumidityChartView(displayData: timeDataSeries.displayData)
    }
}
