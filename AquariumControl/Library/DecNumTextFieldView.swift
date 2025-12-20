//
//  DecNumTextField.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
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

struct DecNumTextFieldView: View {
    @Binding var duration: Double
    let formatter: NumberFormatter
    let title: String
    let unit: String
    
    init(duration: Binding<Double>, formatter: NumberFormatter, title: String, unit: String) {
        self._duration = duration
        self.formatter = formatter
        self.title = title
        self.unit = unit
    }
    
    var body: some View {
        HStack {
            Text(title)
            TextField(unit, value: $duration, formatter: formatter)
                //.keyboardType(.decimalPad) 08.10.2023 broke after XCode Update
                .multilineTextAlignment(.trailing)
        }
        .padding()
    }
}

#if arch(arm64) && canImport(PreviewSnapshots)
import PreviewSnapshots

struct DecNumTextField_Previews: PreviewProvider {

    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<DecNumTextFieldPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "DecNumTextFieldView - standard", state: DecNumTextFieldPreviewState()),
            ],
            configure: { state in
                DecNumTextFieldView(
                    duration: .constant(state.duration),
                    formatter: NumberFormatter(),
                    title: "Preview",
                    unit: "sec"
                )
            }
        )
    }
    
    struct DecNumTextFieldPreviewState {
        var duration = Double(5)
    }
}
#endif
