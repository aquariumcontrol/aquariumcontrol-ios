//
//  TimeDataSeriesMainTankLevelChartView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI
import Charts

struct TimeDataSeriesMainTankLevelChartView: View {
    var displayData: TimeDataSeries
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
                AxisMarks(values: .stride(by: .hour, count: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYAxisLabel("ON/OFF")
            .chartForegroundStyleScale([displayData.mainTankLevelSwitchPositionDataSeriesName: Color.blue])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }
}

struct TimeDataSeriesMainTankLevelChartView_Previews: PreviewProvider {
    static var previews: some View {
        let timeDataSeries = TimeDataSeriesMockData()
        TimeDataSeriesMainTankLevelChartView(displayData: timeDataSeries.displayData)
    }
}
