//
//  Overview.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.07.23.
//

import SwiftUI

struct SummaryView<ViewModelSummaryData>: View where ViewModelSummaryData: SummaryDataProvider  {
    @ObservedObject var overviewGetData: ViewModelSummaryData

    var body: some View {
        VStack {
            Text("Timestamp: \(overviewGetData.tableData.timestamp)").font(.system(size: 12))
            Text("Temperature [°C]: Water=\(overviewGetData.tableData.tempWater) Ambient=\(overviewGetData.tableData.tempAmbient)").font(.system(size: 12))
            Text("pH: \(overviewGetData.tableData.pH) Conductivity [µS/cm]: \(overviewGetData.tableData.conductivity)").font(.system(size: 12))
            Text("Humidity [%]: \(overviewGetData.tableData.humidityAmbient) Tank level: \(overviewGetData.tableData.tankLevelSwitch)").font(.system(size: 12))
            Text("Surface ventilation: \(overviewGetData.tableData.surfaceVentilation) Heating: \(overviewGetData.tableData.heating)").font(.system(size: 12))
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
