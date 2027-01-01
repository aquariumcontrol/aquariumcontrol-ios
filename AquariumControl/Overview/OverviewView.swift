//
//  OverviewView.swift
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

/// A view that displays an overview of the aquarium's live status in a two-row tile layout.
// [impl->SW_REQ__ios__ui_overview_dashboard]
struct OverviewView<ViewModel>: View where ViewModel: OverviewDataProvider {
    /// The data provider for the overview view.
    var overviewGetData: ViewModel

    private var waterLevelBorderColor: Color? {
        switch overviewGetData.tableData.tankLevelSwitch.trimmingCharacters(in: .whitespacesAndNewlines).uppercased() {
        case "HIGH":
            return .green
        case "LOW":
            return .yellow
        default:
            return nil
        }
    }

    private var heatingBorderColor: Color? {
        overviewGetData.tableData.heating ? .red : nil
    }

    private var ventilationBorderColor: Color? {
        overviewGetData.tableData.surfaceVentilation ? .blue : nil
    }

    /// The body of the overview view.
    var body: some View {
        VStack(spacing: 8) {
            // Row 1: Water temperature, pH, Conductivity
            HStack(spacing: 8) {
                OverviewTile(
                    symbolName: "thermometer.medium",
                    value: String(format: "%.1f", overviewGetData.tableData.tempWater),
                    unit: "°C",
                    label: "Temp"
                )
                OverviewTile(
                    symbolName: "flask",
                    value: String(format: "%.2f", overviewGetData.tableData.pH),
                    label: "pH"
                )
                OverviewTile(
                    symbolName: "bolt",
                    value: String(format: "%.0f", overviewGetData.tableData.conductivity),
                    unit: "µS",
                    label: "Conductivity"
                )
            }

            // Row 2: Water level, Heating, Ventilation
            HStack(spacing: 8) {
                OverviewTile(
                    symbolName: "water.waves",
                    value: overviewGetData.tableData.tankLevelSwitch,
                    label: "Level",
                    borderColor: waterLevelBorderColor
                )
                OverviewTile(
                    symbolName: "glowplug",
                    value: overviewGetData.tableData.heatingStateString,
                    label: "Heating",
                    borderColor: heatingBorderColor
                )
                OverviewTile(
                    symbolName: "fanblades",
                    value: overviewGetData.tableData.ventilationStateString,
                    label: "Ventilation",
                    borderColor: ventilationBorderColor
                )
            }

            Text("Updated: \(overviewGetData.tableData.timestamp, formatter: DateFormatter.defaultDisplayFormatter)")
                .font(.system(size: 10))
                .foregroundStyle(.secondary)
                .padding(.top, 2)
        }
        .padding(10)
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(12)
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

/// A preview provider for `OverviewView`.
@MainActor
struct Overview_Previews: PreviewProvider {
    /// The previews for `OverviewView`.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }

    /// The snapshots for the preview.
    @MainActor
    static var snapshots: PreviewSnapshots<OverviewMockData> {
        PreviewSnapshots(
            configurations: [
                .init(name: "OverviewView - standard", state: OverviewMockData.mock),
                .init(name: "OverviewView - low level, actuators off", state: OverviewMockData.mockLowLevelOff)
            ],
            configure: { state in
                OverviewView(overviewGetData: state)
            }
        )
    }
}
#endif
