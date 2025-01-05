//
//  HeatingDailyStatsView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
//

import SwiftUI
import Charts

struct HeatingStatsView<ViewModel>: View where ViewModel: HeatingStatsDataProtocol {
    var heatingStatsData: ViewModel

    var body: some View {
        
            VStack {
                Text("Heating daily statistics").font(.headline).bold()
                HStack {
                    Text("\(heatingStatsData.energyYScale[0], specifier: "%.1f") ... \(heatingStatsData.energyYScale[1], specifier: "%.1f") kWh").font(.caption).frame(maxWidth: .infinity, alignment: .leading).foregroundStyle(.gray).padding()
                    Text("\(heatingStatsData.temperatureYScale[0], specifier: "%2.0f") ... \(heatingStatsData.temperatureYScale[1], specifier: "%2.0f")°C").font(.caption).frame(maxWidth: .infinity, alignment: .trailing).foregroundStyle(.gray).padding()
                }
                ZStack {
                    
                    Chart {
                        ForEach(heatingStatsData.energyDailyStatsDataSeries, id: \.date) { item in
                            BarMark(
                                x: .value(heatingStatsData.energyDailyStatsDataSeriesXUnit, item.date),
                                y: .value(heatingStatsData.energyDailyStatsDataSeriesYUnit, item.dailyStatsValue)
                                //series: .value(heatingStatsData.energyDailyStatsDataSeriesName, "C")
                            )
                            .foregroundStyle(.red)
                            .interpolationMethod(.stepCenter)
                        }
                    }
                    .chartXAxis {
                        AxisMarks(values: .stride(by: .month, count: 4)) { value in
                            AxisGridLine()
                            AxisValueLabel(format: .dateTime.month())
                        }
                    }
                    .chartYAxis(.hidden)
                    .chartForegroundStyleScale([heatingStatsData.ambientTemperatureDailyStatsDataSeriesName: Color.green, heatingStatsData.waterTemperatureDailyStatsDataSeriesName: Color.blue, heatingStatsData.energyDailyStatsDataSeriesName: Color.red])
                    .chartYScale(domain: heatingStatsData.energyYScale)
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
                    .chartXAxis(.hidden)
                    .chartXAxis {
                        AxisMarks(values: .stride(by: .month, count: 1)) { value in
                            AxisGridLine()
                            AxisValueLabel(format: .dateTime.month())
                        }
                    }
                    .chartForegroundStyleScale([heatingStatsData.ambientTemperatureDailyStatsDataSeriesName: Color.green, heatingStatsData.waterTemperatureDailyStatsDataSeriesName: Color.blue, heatingStatsData.energyDailyStatsDataSeriesName: Color.red])
                    .chartLegend(.visible)
                    .chartYScale(domain: heatingStatsData.temperatureYScale)
                    .chartYAxis(.hidden)
                    .frame(height: 300)
                    .padding()
                }
      
        }
        .border(.primary)
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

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
#endif
