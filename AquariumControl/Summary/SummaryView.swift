//
//  SummaryView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.07.23.
//

import SwiftUI

struct SummaryView<ViewModel>: View where ViewModel: SummaryDataProvider {
    @ObservedObject var overviewGetData: ViewModel
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Group {
                Text("Timestamp: \(overviewGetData.tableData.timestamp, formatter: DateFormatter.defaultDisplayFormatter)")
                
                Text("Temperature [°C]:")
                Text("  Water: \(overviewGetData.tableData.tempWater, specifier: "%.1f")")
                Text("  Ambient: \(overviewGetData.tableData.tempAmbient, specifier: "%.1f")")
                
                Text("pH: \(overviewGetData.tableData.pH, specifier: "%.2f")")
                Text("Conductivity [µS/cm]: \(overviewGetData.tableData.conductivity, specifier: "%.0f")")
                
                Text("Humidity [%]: \(overviewGetData.tableData.humidityAmbient, specifier: "%.1f")")
                Text("Tank level: \(overviewGetData.tableData.tankLevelSwitch)")
                
                Text("Surface ventilation: \(overviewGetData.tableData.ventilationStateString)")
                Text("Heating: \(overviewGetData.tableData.heatingStateString)")
            }
            .font(.system(size: 14))
        }
        .padding()
        .task {
            await overviewGetData.loadData()
        }
        .refreshable {
            await overviewGetData.loadData()
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct Summary_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<SummaryMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "SummaryView - standard", state: SummaryMockData())
            ],
            configure: { state in
                SummaryView(overviewGetData: state)
            }
        )
    }
}
#endif
