//
//  CompactSignalRow.swift
//  AquariumControl
//
//  Created by Uwe Martin on 19.12.25.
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

/// A view that displays a label and a value in a compact horizontal row.
struct CompactSignalRow: View {
    /// The label for the signal.
    let label: String
    /// The value of the signal.
    let value: String
    
    /// The body of the view.
    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
        .font(.system(size: 12)) // Reduced size for compactness
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// A preview provider for CompactSignalRow.
struct CompactSignalRow_Previews: PreviewProvider {
    /// The previews for CompactSignalRow.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for CompactSignalRow.
    static var snapshots: PreviewSnapshots<RowPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "CompactRow - standard", state: RowPreviewState(label: "Water Temperature", value: "25.5°C")),
                .init(name: "CompactRow - long label", state: RowPreviewState(label: "Ambient temperature / humidity", value: "23.0°C / 70%")),
                .init(name: "CompactRow - status", state: RowPreviewState(label: "Heating", value: "ON"))
            ],
            configure: { state in
                CompactSignalRow(label: state.label, value: state.value)
                    .padding()
                    .frame(width: 300) // Constrain width to simulate the OverviewView container
            }
        )
    }
    
    /// A structure representing the state for CompactSignalRow preview.
    struct RowPreviewState {
        /// The label for the row in preview.
        let label: String
        /// The value for the row in preview.
        let value: String
    }
}
#endif
