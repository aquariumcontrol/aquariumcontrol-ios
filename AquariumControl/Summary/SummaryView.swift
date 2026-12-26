//
//  SummaryView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.07.23.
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

/// A view that displays a summary of the aquarium's status.
// [impl->SW_REQ__ios__ui_summary_dashboard]
struct SummaryView<ViewModel>: View where ViewModel: SummaryDataProvider {
    /// The data provider for the summary view.
    var overviewGetData: ViewModel
    
    /// The body of the summary view.
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                // Group 1: Environment & Water
                VStack(spacing: 4) {
                    CompactSignalRow(label: "Water temperature", value: String(format: "%.1f°C", overviewGetData.tableData.tempWater))
                    CompactSignalRow(label: "pH", value: String(format: "%.2f", overviewGetData.tableData.pH))
                    CompactSignalRow(label: "Conductivity", value: String(format: "%.0f µS", overviewGetData.tableData.conductivity))
                }
                // Group 2: Ambient & Tank
                VStack(spacing: 4) {
                    CompactSignalRow(label: "Ambient temperature", value: String(format: "%.1f°C", overviewGetData.tableData.tempAmbient))
                    CompactSignalRow(label: "Ambient humidity", value: String(format: "%.0f%%", overviewGetData.tableData.humidityAmbient))
                }
            }
            
            Divider()
                       
            HStack {
                // Group 3: Actuators (State)
                VStack(spacing: 4) {
                    CompactSignalRow(label: "Ventilation", value: overviewGetData.tableData.ventilationStateString)
                    CompactSignalRow(label: "Heating", value: overviewGetData.tableData.heatingStateString)
                }
                CompactSignalRow(label: "Tank level", value: overviewGetData.tableData.tankLevelSwitch)
            }
            Text("Updated: \(overviewGetData.tableData.timestamp, formatter: DateFormatter.defaultDisplayFormatter)")
                .font(.system(size: 10))
                .foregroundColor(.gray)
                .padding(.top, 4)
        }
        .padding(10)
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(8)
        .onAppear {
            Task {
                await overviewGetData.loadData()
            }
        }
        .refreshable { await overviewGetData.loadData() }
    }
}


#if DEBUG
import PreviewSnapshots

/// A preview provider for `SummaryView`.
@MainActor
struct Summary_Previews: PreviewProvider {
    /// The previews for `SummaryView`.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for the preview.
    @MainActor
    static var snapshots: PreviewSnapshots<SummaryMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "SummaryView - standard", state: SummaryMockData.mock)
            ],
            configure: { state in
                SummaryView(overviewGetData: state)
            }
        )
    }
}
#endif
