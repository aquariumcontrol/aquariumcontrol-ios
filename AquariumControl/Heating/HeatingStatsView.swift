//
//  HeatingStatsView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.10.2023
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
import SharedAquariumControl
import Charts

/// A view that displays heating statistics including a chart and a table.
struct HeatingStatsView<ViewModel>: View where ViewModel: HeatingStatsDataProtocol {
    /// The provider for heating statistics data.
    var heatingStatsData: ViewModel
    
    // We only display the last 30 entries to ensure the UI stays responsive
    // Moving the slicing out of the body evaluation into local properties
    /// The last 30 entries of the energy series.
    private var energySeries: [DailyStatsDataPoint] { heatingStatsData.energyDailyStatsDataSeries.suffix(30) }
    /// The last 30 entries of the water temperature series.
    private var waterSeries: [DailyStatsDataPoint] { heatingStatsData.waterTemperatureDailyStatsDataSeries.suffix(30) }
    /// The last 30 entries of the ambient temperature series.
    private var ambientSeries: [DailyStatsDataPoint] { heatingStatsData.ambientTemperatureDailyStatsDataSeries.suffix(30) }

    /// The body of the view.
    var body: some View {
        VStack(spacing: 15) {
            Text("Heating daily statistics")
                .font(.headline)
            
            Chart {
                // Energy Bars
                ForEach(energySeries, id: \.date) { item in
                    BarMark(
                        x: .value("Date", item.date),
                        y: .value("Energy", item.dailyStatsValue)
                    )
                    .foregroundStyle(by: .value("Type", "Energy"))
                    .opacity(0.3)
                }
                               
                // Water Temp Line
                ForEach(waterSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("Water", mapTemperatureToEnergy(item.dailyStatsValue)),
                        series: .value("Series", "Water")
                    )
                    .interpolationMethod(.linear) // Linear is much faster than catmullRom
                    .foregroundStyle(by: .value("Type", "Water temperature"))
                }
                
                // Ambient Temp Line
                ForEach(ambientSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("Ambient", mapTemperatureToEnergy(item.dailyStatsValue)),
                        series: .value("Series", "Ambient")
                    )
                    .interpolationMethod(.linear)
                    .foregroundStyle(by: .value("Type", "Ambient temperature"))
                }
            }
            .chartForegroundStyleScale([
                "Energy": .red,
                "Ambient temperature": .green,
                "Water temperature": .blue
            ])
            .chartLegend(.hidden)
            .chartXAxis {
                AxisMarks(values: .stride(by: .day, count: 7)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.day().month())
                }
            }
            .chartYAxis {
                AxisMarks(preset: .extended, values: .automatic(desiredCount: 5)) {
                    AxisGridLine()
                }
            }
            .chartYScale(domain: heatingStatsData.energyYScale[0]...heatingStatsData.energyYScale[1])
            .frame(height: 250)
            
            // Statistics Table
            VStack(spacing: 0) {
                statsRow(label: "Signal", min: "Min", max: "Max", isHeader: true)
                Divider()
                statsRow(
                    label: "Energy (kWh)",
                    min: String(format: "%.2f", minVal(for: heatingStatsData.energyDailyStatsDataSeries)),
                    max: String(format: "%.2f", maxVal(for: heatingStatsData.energyDailyStatsDataSeries)),
                    color: .red
                )
                statsRow(
                    label: "Ambient (°C)",
                    min: String(format: "%.1f", minVal(for: heatingStatsData.ambientTemperatureDailyStatsDataSeries)),
                    max: String(format: "%.1f", maxVal(for: heatingStatsData.ambientTemperatureDailyStatsDataSeries)),
                    color: .green
                )
                statsRow(
                    label: "Water (°C)",
                    min: String(format: "%.1f", minVal(for: heatingStatsData.waterTemperatureDailyStatsDataSeries)),
                    max: String(format: "%.1f", maxVal(for: heatingStatsData.waterTemperatureDailyStatsDataSeries)),
                    color: .blue
                )
            }
            .background(Color(UIColor.tertiarySystemBackground))
            .cornerRadius(8)
            .padding(.horizontal)
        }
        .padding(.vertical)
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(10)
    }

    // MARK: - Table Helpers
    
    /// Creates a row for the statistics table.
    /// - Parameters:
    ///   - label: The label for the row.
    ///   - min: The minimum value.
    ///   - max: The maximum value.
    ///   - isHeader: Whether the row is a header.
    ///   - color: The color for the row indicator.
    /// - Returns: A view representing the statistics row.
    @ViewBuilder
    private func statsRow(label: String, min: String, max: String, isHeader: Bool = false, color: Color? = nil) -> some View {
        HStack {
            HStack(spacing: 8) {
                if let color = color {
                    Circle().fill(color).frame(width: 8, height: 8)
                }
                Text(label)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Text(min)
                .frame(width: 60, alignment: .trailing)
            
            Text(max)
                .frame(width: 60, alignment: .trailing)
        }
        .font(isHeader ? .caption.bold() : .caption)
        .foregroundColor(isHeader ? .secondary : .primary)
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
    }
    
    /// Calculates the maximum value for a series.
    /// - Parameter series: The data series.
    /// - Returns: The maximum value.
    private func maxVal(for series: [DailyStatsDataPoint]) -> Double {
        series.lazy.map { $0.dailyStatsValue }.max() ?? 0.0
    }
    
    /// Calculates the minimum value for a series.
    /// - Parameter series: The data series.
    /// - Returns: The minimum value.
    private func minVal(for series: [DailyStatsDataPoint]) -> Double {
        series.lazy.map { $0.dailyStatsValue }.min() ?? 0.0
    }

    /// Maps a temperature value to the energy Y-axis scale for dual-axis visualization.
    /// - Parameter temp: The temperature value.
    /// - Returns: The mapped energy value.
    private func mapTemperatureToEnergy(_ temp: Double) -> Double {
        let tMin = heatingStatsData.temperatureYScale[0]
        let tMax = heatingStatsData.temperatureYScale[1]
        let eMin = heatingStatsData.energyYScale[0]
        let eMax = heatingStatsData.energyYScale[1]
        let range = tMax - tMin
        guard range > 0 else { return eMin }
        return ((temp - tMin) / range) * (eMax - eMin) + eMin
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// Previews for `HeatingStatsView`.
@MainActor
struct HeatingStats_Previews: PreviewProvider {
    /// The previews.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The preview snapshots.
    @MainActor static var snapshots: PreviewSnapshots<HeatingStatsMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "HeatingStatsView", state: HeatingStatsMockData())
            ],
            configure: { state in
                HeatingStatsView(heatingStatsData: state)
            }
        )
    }
}
#endif
