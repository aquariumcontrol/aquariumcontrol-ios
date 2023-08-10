//
//  DisplayData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import SwiftUI
import Charts

struct ProfitOverTime {
    var date: Date
    var profit: Double
}

struct LineChart: View {
    var body: some View {

    let displayData = DisplayData()
    
        ScrollView(.vertical) {
            Text("Temperature")
            Chart {
                ForEach(displayData.temperatureDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[°C]", item.temperature),
                        series: .value("Temperature", "A")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.temperatureFilteredDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[°C]", item.temperature),
                        series: .value("Temperature Filtered", "B")
                    )
                    .foregroundStyle(by: .value("Test", "Test"))
                    .foregroundStyle(.blue)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.ambientTemperatureDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[°C]", item.temperature),
                        series: .value("Temperature", "C")
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.cardinal)
                }
            }
            .chartYAxisLabel("°C")
            .chartLegend(position: .bottomLeading, alignment: .bottomLeading) {
                HStack {
                    BasicChartSymbolShape.circle
                        .frame(width: 10, height: 10)
                        .foregroundColor(.red)
                    Text("Temperature").foregroundColor(.red)
                }
            }
            .chartYScale(domain: displayData.temperatureYScale)
            .frame(height: 300)
            
            Text("Actuators")
            Chart {
                ForEach(displayData.surfaceVentilationDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[ON/OFF]", item.isOn),
                        series: .value("Surface Ventilation", "A")
                    )
                    .foregroundStyle(.yellow)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.heaterDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[ON/OFF]", item.isOn),
                        series: .value("Heater", "B")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.refillInProgressDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[ON/OFF]", item.isOn),
                        series: .value("Refill in progress", "C")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.stepCenter)
                }
            }
            .chartYAxisLabel("ON")
            .frame(height: 300)

            Text("pH")
            Chart {
                ForEach(displayData.pHDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[-]", item.pH),
                        series: .value("pH", "A")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.pHFilteredDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[-]", item.pH),
                        series: .value("pH Filtered", "B")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.cardinal)
                }
            }
            .chartYScale(domain: displayData.pHYScale)
            .chartYScale(domain: [6, 8])
            .frame(height: 300)

            Text("Conductivity")
            Chart {
                ForEach(displayData.conductivityDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[uS/cm]", item.conductivity),
                        series: .value("Conductivity", "A")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.conductivityFilteredDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[uS/cm]", item.conductivity),
                        series: .value("Conductivity Filtered", "B")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.conductivityFilteredCompensatedDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[uS/cm]", item.conductivity),
                        series: .value("Conductivity Filtered Compensated", "C")
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.cardinal)
                }
            }
            .chartYScale(domain: displayData.conductivityYScale)
            .chartYAxisLabel("uS/cm")
            .frame(height: 300)

            Text("Humidity")
            Chart {
                ForEach(displayData.humidityDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value("Date", item.date),
                        y: .value("[%]", item.humidity),
                        series: .value("Humidity", "A")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.cardinal)
                }
            }
            .chartYAxisLabel("%")
            .frame(height: 300)
            .chartYScale(domain: displayData.humidityYScale)
        }
    }
}

struct Display: View {
    @EnvironmentObject var serverProfileData: ServerProfileData

    var body: some View {
        Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
        
        LineChart()
    }
}

struct Display_Previews: PreviewProvider {
    static var previews: some View {
        Display()
    }
}
