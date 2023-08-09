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
        
        Chart {
            ForEach(displayData.humidityDataSeries, id: \.date) { item in
                LineMark(
                    x: .value("Date", item.date),
                    y: .value("[%]", item.humidity),
                    series: .value("Humidity", "A")
                )
                .foregroundStyle(.blue)
            }
            ForEach(displayData.temperatureDataSeries, id: \.date) { item in
                LineMark(
                    x: .value("Date", item.date),
                    y: .value("[deg C]", item.temperature),
                    series: .value("Temperature", "B")
                )
                .foregroundStyle(.green)
            }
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
