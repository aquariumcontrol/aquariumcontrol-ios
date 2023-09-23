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

struct TemperatureView : View {
    var displayData: DisplayData

    var body : some View {
        
        VStack {
            Text("Temperature").font(.headline).bold()
            Chart {
                ForEach(displayData.temperatureDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.temperatureDataSeriesXUnit, item.date),
                        y: .value(displayData.temperatureDataSeriesYUnit, item.temperature),
                        series: .value(displayData.temperatureDataSeriesName, "A")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.temperatureFilteredDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.temperatureFilteredDataSeriesXUnit, item.date),
                        y: .value(displayData.temperatureFilteredDataSeriesYUnit, item.temperature),
                        series: .value(displayData.temperatureFilteredDataSeriesName, "B")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.ambientTemperatureDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.ambientTemperatureDataSeriesXUnit, item.date),
                        y: .value(displayData.ambientTemperatureDataSeriesYUnit, item.temperature),
                        series: .value(displayData.ambientTemperatureDataSeriesName, "C")
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.cardinal)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYAxisLabel("°C")
            .chartForegroundStyleScale([displayData.temperatureDataSeriesName: Color.red, displayData.temperatureFilteredDataSeriesName: Color.blue, displayData.ambientTemperatureDataSeriesName: Color.green])
            .chartLegend(.visible)
            .chartYScale(domain: displayData.temperatureYScale)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }
}

struct ActuatorView: View {
    var displayData: DisplayData
    
    var body: some View {
        VStack {
            Text("Actuators").font(.headline).bold()
            Chart {
                ForEach(displayData.surfaceVentilationDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.surfaceVentilationDataSeriesXUnit, item.date),
                        y: .value(displayData.surfaceVentilationDataSeriesYUnit, item.isOn),
                        series: .value(displayData.surfaceVentilationDataSeriesName, "A")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.heaterDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.heaterDataSeriesXUnit, item.date),
                        y: .value(displayData.heaterDataSeriesYUnit, item.isOn),
                        series: .value(displayData.heaterDataSeriesName, "B")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.stepCenter)
                }
                ForEach(displayData.refillInProgressDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.refillInProgressDataSeriesXUnit, item.date),
                        y: .value(displayData.refillInProgressDataSeriesYUnit, item.isOn),
                        series: .value(displayData.refillInProgressDataSeriesName, "C")
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.stepCenter)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYAxisLabel("ON")
            .chartForegroundStyleScale([displayData.surfaceVentilationDataSeriesName: Color.blue, displayData.heaterDataSeriesName: Color.red, displayData.refillInProgressDataSeriesName: Color.green])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        }
        .border(.primary)
    }
}

struct pHView: View {
    var displayData: DisplayData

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

struct ConductivityView: View {
    var displayData: DisplayData
    
    var body: some View {
        VStack {
            Text("Conductivity").font(.headline).bold()
            Chart {
                ForEach(displayData.conductivityDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.conductivityDataSeriesXUnit, item.date),
                        y: .value(displayData.conductivityDataSeriesYUnit, item.conductivity),
                        series: .value(displayData.conductivityDataSeriesName, "A")
                    )
                    .foregroundStyle(.red)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.conductivityFilteredDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.conductivityFilteredDataSeriesXUnit, item.date),
                        y: .value(displayData.conductivityFilteredDataSeriesYUnit, item.conductivity),
                        series: .value(displayData.conductivityDataSeriesName, "B")
                    )
                    .foregroundStyle(.blue)
                    .interpolationMethod(.cardinal)
                }
                ForEach(displayData.conductivityFilteredCompensatedDataSeries, id: \.date) { item in
                    LineMark(
                        x: .value(displayData.conductivityFilteredCompensatedDataSeriesXUnit, item.date),
                        y: .value(displayData.conductivityFilteredCompensatedDataSeriesYUnit, item.conductivity),
                        series: .value(displayData.conductivityFilteredCompensatedDataSeriesName, "C")
                    )
                    .foregroundStyle(.green)
                    .interpolationMethod(.cardinal)
                }
            }
            .chartXAxis {
                AxisMarks(values: .stride(by: .hour, count: 4)) { value in
                    AxisGridLine()
                    AxisValueLabel(format: .dateTime.hour())
                }
            }
            .chartYScale(domain: displayData.conductivityYScale)
            .chartYAxisLabel("uS/cm")
            .chartForegroundStyleScale([displayData.conductivityDataSeriesName: Color.red, displayData.conductivityFilteredDataSeriesName: Color.blue, displayData.conductivityFilteredCompensatedDataSeriesName: Color.green])
            .chartLegend(.visible)
            .frame(height: 300)
            .padding()
        } .border(.primary)
    }
}

struct HumidityView: View {
    var displayData : DisplayData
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

struct MainTankLevelView: View {
    var displayData: DisplayData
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

struct ChartView: View {
    @ObservedObject var displayGetData : DisplayGetData
    
    var body: some View {
           
        ScrollView(.vertical) {
            TemperatureView(displayData: displayGetData.displayData)
            ActuatorView(displayData: displayGetData.displayData)
            pHView(displayData: displayGetData.displayData)
            ConductivityView(displayData: displayGetData.displayData)
            HumidityView(displayData: displayGetData.displayData)
            MainTankLevelView(displayData: displayGetData.displayData)
        }
    }
}

struct Display: View {
    @ObservedObject var displayGetData: DisplayGetData
    @EnvironmentObject var serverProfileData: ServerProfileData

    var body: some View {
        Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
        
        ChartView(displayGetData: displayGetData)
    }
}

struct Display_Previews: PreviewProvider {
    static var previews: some View {
        Display(displayGetData: DisplayGetData(serverProfile: ServerProfile())).environmentObject(ServerProfileData())
    }
}
