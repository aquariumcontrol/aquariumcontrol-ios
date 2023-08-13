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
            VStack {
                Text("Temperature").font(.headline).bold()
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
                .chartForegroundStyleScale(["Temperature": Color.red, "Temperature filtered": Color.blue, "Ambient temperature": Color.green])
                .chartLegend(.visible)
                .chartYScale(domain: displayData.temperatureYScale)
                .frame(height: 300)
                .padding()
            }
            .border(.black)
            
            VStack {
                Text("Actuators").font(.headline).bold()
                Chart {
                    ForEach(displayData.surfaceVentilationDataSeries, id: \.date) { item in
                        LineMark(
                            x: .value("Date", item.date),
                            y: .value("[ON/OFF]", item.isOn),
                            series: .value("Surface ventilation", "A")
                        )
                        .foregroundStyle(.blue)
                        .interpolationMethod(.stepCenter)
                    }
                    ForEach(displayData.heaterDataSeries, id: \.date) { item in
                        LineMark(
                            x: .value("Date", item.date),
                            y: .value("[ON/OFF]", item.isOn),
                            series: .value("Heater", "B")
                        )
                        .foregroundStyle(.red)
                        .interpolationMethod(.stepCenter)
                    }
                    ForEach(displayData.refillInProgressDataSeries, id: \.date) { item in
                        LineMark(
                            x: .value("Date", item.date),
                            y: .value("[ON/OFF]", item.isOn),
                            series: .value("Refill in progress", "C")
                        )
                        .foregroundStyle(.green)
                        .interpolationMethod(.stepCenter)
                    }
                }
                .chartYAxisLabel("ON")
                .chartForegroundStyleScale(["Surface ventilation": Color.blue, "Heater": Color.red, "Refill in progress": Color.green])
                .chartLegend(.visible)
                .frame(height: 300)
                .padding()
            }
            .border(.black)
            
            VStack {
                Text("pH").font(.headline).bold()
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
                .chartForegroundStyleScale(["pH": Color.red, "pH filtered": Color.blue])
                .chartLegend(.visible)
                .frame(height: 300)
                .padding()
            }
            .border(.black)
            
            VStack {
                Text("Conductivity").font(.headline).bold()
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
                .chartForegroundStyleScale(["Conductivity": Color.red, "Conductivity filtered": Color.blue, "Conductivitiy filtered+compensated": Color.green])
                .chartLegend(.visible)
                .frame(height: 300)
                .padding()
            } .border(.black)
            
            VStack {
                Text("Humidity").font(.headline).bold()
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
                .chartForegroundStyleScale(["Humidity": Color.blue])
                .chartLegend(.visible)
                .frame(height: 300)
                .chartYScale(domain: displayData.humidityYScale)
                .padding()
            }
            .border(.black)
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
