//
//  TimeDataSeriespHChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct TimeDataSeriespHChartView: View {
    var displayData: TimeDataSeries

    var body: some View {
        VStack {
            Text("pH").font(.headline).bold()
            Chart {
                ForEach(displayData.pHDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.pHDataSeriesXUnit, item.date),
                        y: .value(displayData.pHDataSeriesYUnit, item.pH),
                        series: .value(displayData.pHDataSeriesName, "A")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.pHFilteredDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.pHFilteredDataSeriesXUnit, item.date),
                        y: .value(displayData.pHFilteredDataSeriesYUnit, item.pH),
                        series: .value(displayData.pHFilteredDataSeriesName, "B")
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
            .chartYScale(domain: displayData.pHYScale)
            .chartForegroundStyleScale([displayData.pHDataSeriesName: Color.red, displayData.pHFilteredDataSeriesName: Color.blue])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }
}

struct TimeDataSeriespHChartView_Previews: PreviewProvider {
    static var previews: some View {
        let timeDataSeries = TimeDataSeriesMockData()
        TimeDataSeriespHChartView(displayData: timeDataSeries.displayData)
    }
}

