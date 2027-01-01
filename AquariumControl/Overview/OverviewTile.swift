//
//  OverviewTile.swift
//  AquariumControl
//
//  Created by Uwe Martin on 01.01.27.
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

/// A single status tile styled after the AquariumControl web dashboard.
// [impl->SW_REQ__ios__ui_overview_dashboard]
struct OverviewTile: View {
    @Environment(\.colorScheme) private var colorScheme

    let symbolName: String
    let value: String
    let unit: String?
    let label: String
    let borderColor: Color?

    init(
        symbolName: String,
        value: String,
        unit: String? = nil,
        label: String,
        borderColor: Color? = nil
    ) {
        self.symbolName = symbolName
        self.value = value
        self.unit = unit
        self.label = label
        self.borderColor = borderColor
    }

    private var tileBackground: Color {
        colorScheme == .dark
            ? Color(UIColor.tertiarySystemBackground)
            : Color(UIColor.systemBackground)
    }

    private var symbolColor: Color {
        borderColor ?? Color.secondary
    }

    private var strokeColor: Color {
        borderColor ?? Color.primary.opacity(colorScheme == .dark ? 0.14 : 0.08)
    }

    private var strokeWidth: CGFloat {
        borderColor != nil ? 2.0 : 1.0
    }

    var body: some View {
        VStack(spacing: 4) {
            Image(systemName: symbolName)
                .font(.system(size: 20, weight: .medium))
                .foregroundStyle(symbolColor)
                .frame(height: 24)

            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(Color.accentColor)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                if let unit {
                    Text(unit)
                        .font(.system(size: 10, weight: .semibold))
                        .foregroundStyle(Color.accentColor.opacity(0.85))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                }
            }

            Text(label)
                .font(.system(size: 9, weight: .medium))
                .foregroundStyle(.secondary)
                .textCase(.uppercase)
                .lineLimit(1)
                .minimumScaleFactor(0.75)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .padding(.horizontal, 6)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(tileBackground)
                .shadow(
                    color: Color.black.opacity(colorScheme == .dark ? 0.25 : 0.07),
                    radius: 3,
                    x: 0,
                    y: 2
                )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .strokeBorder(strokeColor, lineWidth: strokeWidth)
        )
    }
}

#if DEBUG
import PreviewSnapshots

/// Preview state describing a single `OverviewTile` variation.
struct OverviewTilePreviewState {
    let symbolName: String
    let value: String
    let unit: String?
    let label: String
    let borderColor: Color?

    init(
        symbolName: String,
        value: String,
        unit: String? = nil,
        label: String,
        borderColor: Color? = nil
    ) {
        self.symbolName = symbolName
        self.value = value
        self.unit = unit
        self.label = label
        self.borderColor = borderColor
    }
}

/// Preview and snapshot configurations for every `OverviewTile` type and boundary variation.
@MainActor
struct OverviewTile_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }

    private static func makePreviewView(for state: OverviewTilePreviewState) -> some View {
        OverviewTile(
            symbolName: state.symbolName,
            value: state.value,
            unit: state.unit,
            label: state.label,
            borderColor: state.borderColor
        )
        .frame(width: 112)
        .padding(16)
        .background(Color(UIColor.secondarySystemBackground))
    }

    /// Snapshots for the Water Temperature tile.
    static var waterTemperatureSnapshots: PreviewSnapshots<OverviewTilePreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Temp - default",
                    state: OverviewTilePreviewState(
                        symbolName: "thermometer.medium",
                        value: "25.0",
                        unit: "°C",
                        label: "Temp"
                    )
                )
            ],
            configure: makePreviewView
        )
    }

    /// Snapshots for the pH tile.
    static var phSnapshots: PreviewSnapshots<OverviewTilePreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "pH - default",
                    state: OverviewTilePreviewState(
                        symbolName: "flask",
                        value: "7.00",
                        label: "pH"
                    )
                )
            ],
            configure: makePreviewView
        )
    }

    /// Snapshots for the Conductivity tile.
    static var conductivitySnapshots: PreviewSnapshots<OverviewTilePreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Conductivity - default",
                    state: OverviewTilePreviewState(
                        symbolName: "bolt",
                        value: "50000",
                        unit: "µS",
                        label: "Conductivity"
                    )
                )
            ],
            configure: makePreviewView
        )
    }

    /// Snapshots for the Water Level tile across all boundary variations (green HIGH, yellow LOW, no boundary NA).
    static var waterLevelSnapshots: PreviewSnapshots<OverviewTilePreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Level - high green border",
                    state: OverviewTilePreviewState(
                        symbolName: "water.waves",
                        value: "HIGH",
                        label: "Level",
                        borderColor: .green
                    )
                ),
                .init(
                    name: "Level - low yellow border",
                    state: OverviewTilePreviewState(
                        symbolName: "water.waves",
                        value: "LOW",
                        label: "Level",
                        borderColor: .yellow
                    )
                ),
                .init(
                    name: "Level - no border",
                    state: OverviewTilePreviewState(
                        symbolName: "water.waves",
                        value: "NA",
                        label: "Level"
                    )
                )
            ],
            configure: makePreviewView
        )
    }

    /// Snapshots for the Heating tile with (ON, red) and without (OFF) colored boundary.
    static var heatingSnapshots: PreviewSnapshots<OverviewTilePreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Heating - on red border",
                    state: OverviewTilePreviewState(
                        symbolName: "glowplug",
                        value: "ON",
                        label: "Heating",
                        borderColor: .red
                    )
                ),
                .init(
                    name: "Heating - off no border",
                    state: OverviewTilePreviewState(
                        symbolName: "glowplug",
                        value: "OFF",
                        label: "Heating"
                    )
                )
            ],
            configure: makePreviewView
        )
    }

    /// Snapshots for the Ventilation tile with (ON, blue) and without (OFF) colored boundary.
    static var ventilationSnapshots: PreviewSnapshots<OverviewTilePreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Ventilation - on blue border",
                    state: OverviewTilePreviewState(
                        symbolName: "fanblades",
                        value: "ON",
                        label: "Ventilation",
                        borderColor: .blue
                    )
                ),
                .init(
                    name: "Ventilation - off no border",
                    state: OverviewTilePreviewState(
                        symbolName: "fanblades",
                        value: "OFF",
                        label: "Ventilation"
                    )
                )
            ],
            configure: makePreviewView
        )
    }

    /// Combined configurations across all tile types for Xcode Previews.
    static var snapshots: PreviewSnapshots<OverviewTilePreviewState> {
        PreviewSnapshots(
            configurations: waterTemperatureSnapshots.configurations
                + phSnapshots.configurations
                + conductivitySnapshots.configurations
                + waterLevelSnapshots.configurations
                + heatingSnapshots.configurations
                + ventilationSnapshots.configurations,
            configure: makePreviewView
        )
    }
}
#endif
