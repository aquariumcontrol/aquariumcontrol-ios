//
//  HeatingDailyStatsView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 24.09.23.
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

struct HeatingStatsView<ViewModel>: View where ViewModel: HeatingStatsDataProtocol {
    // Note: We observe the object to ensure view redraws when data changes
    @ObservedObject var heatingStatsData: ViewModel

    var body: some View {
        VStack(spacing: 10) {
            Text("Heating daily statistics")
                .font(.headline)
            
            // Legend / Scale Info
            HStack {
                Text("\(heatingStatsData.energyYScale[0], specifier: "%.1f")...\(heatingStatsData.energyYScale[1], specifier: "%.1f") kWh")
                    .font(.caption)
                    .foregroundColor(.red)
                Spacer()
                Text("\(heatingStatsData.temperatureYScale[0], specifier: "%.0f")...\(heatingStatsData.temperatureYScale[1], specifier: "%.0f") °C")
                    .font(.caption)
                    .foregroundColor(.blue)
            }
            .padding(.horizontal)

            Chart {
                // 1. Energy Bars (Left Axis context)
                ForEach(heatingStatsData.energyDailyStatsDataSeries, id: \.date) { item in
                    BarMark(
                        x: .value("Date", item.date),
                        y: .value("Energy", item.dailyStatsValue)
                    )
                    .foregroundStyle(.red.opacity(0.6))
                }
                
                // 2. Ambient Temp Line (Right Axis context)
                ForEach(heatingStatsData.ambientTemperatureDailyStatsDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("Ambient", item.dailyStatsValue)
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.catmullRom)
                }
                
                // 3. Water Temp Line (Right Axis context)
                ForEach(heatingStatsData.waterTemperatureDailyStatsDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("Water", item.dailyStatsValue)
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.catmullRom)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .day, count: 7)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.day().month())
                }
            }
            .frame(height: 300)
            .padding()
        }
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(10)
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
