//
//  HeatingDailyStatsView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
//

import PreviewSnapshots
import SwiftUI
import Charts

struct HeatingStatsView<ViewModel>: View where ViewModel: HeatingStatsDataProtocol {
    var heatingStatsData: ViewModel

    var body: some View {
        
        VStack {
            Text("Heating daily statistics").font(.headline).bold()
            ZStack {
                Chart {
                    ForEach(heatingStatsData.energyDailyStatsDataSeries, id: \.date) { item in
                        BarMark(
                            x: .value(heatingStatsData.energyDailyStatsDataSeriesXUnit, item.date),
                            y: .value(heatingStatsData.energyDailyStatsDataSeriesYUnit, item.dailyStatsValue)
                        )
                        .foregroundStyle(.red)
                        .interpolationMethod(.stepCenter)
                    }
                }
                .chartXAxis(.hidden)
                .chartForegroundStyleScale([heatingStatsData.ambientTemperatureDailyStatsDataSeriesName: Color.green, heatingStatsData.waterTemperatureDailyStatsDataSeriesName: Color.blue, heatingStatsData.energyDailyStatsDataSeriesName: Color.red])
                .chartYScale(domain: heatingStatsData.energyYScale)
                .chartYAxisLabel("kWh", position: .topLeading)
                .chartYAxis {
                    AxisMarks(position: .leading, values: .stride(by: 0.2)) { _ in
                        AxisGridLine()
                        AxisTick()
                        AxisValueLabel(centered: false)
                    }
                    // dummy axis to align both charts
                    AxisMarks(position: .trailing, values: [10]) { _ in
                        AxisValueLabel(centered: false).foregroundStyle(.clear)
                    }
                }
                .frame(height: 300)
                .padding()

                Chart {
                    ForEach(heatingStatsData.ambientTemperatureDailyStatsDataSeries, id: \.date) { item in
                        LineMark(
                            x: .value(heatingStatsData.ambientTemperatureDailyStatsDataSeriesXUnit, item.date),
                            y: .value(heatingStatsData.ambientTemperatureDailyStatsDataSeriesYUnit, item.dailyStatsValue),
                            series: .value(heatingStatsData.ambientTemperatureDailyStatsDataSeriesName, "A")
                        )
                        .foregroundStyle(.green)
                        .interpolationMethod(.cardinal)
                    }
                    ForEach(heatingStatsData.waterTemperatureDailyStatsDataSeries, id: \.date) { item in
                        LineMark(
                            x: .value(heatingStatsData.waterTemperatureDailyStatsDataSeriesXUnit, item.date),
                            y: .value(heatingStatsData.waterTemperatureDailyStatsDataSeriesYUnit, item.dailyStatsValue),
                            series: .value(heatingStatsData.waterTemperatureDailyStatsDataSeriesName, "B")
                        )
                        .foregroundStyle(.blue)
                        .interpolationMethod(.cardinal)
                    }
                }
                .chartXAxis {
                    AxisMarks(values: .stride(by: .month, count: 1)) { value in
                        AxisGridLine()
                        AxisValueLabel(format: .dateTime.month())
                    }
                }
                .chartYAxisLabel("°C", position: .automatic)
                .chartForegroundStyleScale([heatingStatsData.ambientTemperatureDailyStatsDataSeriesName: Color.green, heatingStatsData.waterTemperatureDailyStatsDataSeriesName: Color.blue, heatingStatsData.energyDailyStatsDataSeriesName: Color.red])
                .chartLegend(.visible)
                .chartYScale(domain: heatingStatsData.temperatureYScale)
                .chartYAxis {
                    // dummy axis to align both charts
                    AxisMarks(position: .leading, values: [10]) { _ in
                        AxisValueLabel(centered: false).foregroundStyle(.clear)
                    }
                    AxisMarks(position: .trailing, values: .stride(by: 1.0)) { _ in
                        AxisValueLabel(centered: false)
                    }
                }
                .frame(height: 300)
                .padding()
            }
        }
        .border(.primary)
    }
}

struct HeatingStats_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<HeatingStatsMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "HeatingStatsView - standard", state: HeatingStatsMockData())
            ],
            configure: { state in
                HeatingStatsView(heatingStatsData: HeatingStatsMockData())
            }
        )
    }
}
