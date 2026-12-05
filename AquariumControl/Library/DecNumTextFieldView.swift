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

/// A view that provides a text field for entering decimal numbers.
struct DecNumTextFieldView: View {
    /// A binding to the decimal value.
    @Binding var duration: Double
    /// The number formatter to use for the text field.
    let formatter: NumberFormatter
    /// The title of the text field.
    let title: String
    /// The unit of the value.
    let unit: String
    
    /// Initializes a new decimal number text field view.
    /// - Parameters:
    ///   - duration: A binding to the decimal value.
    ///   - formatter: The number formatter to use for the text field.
    ///   - title: The title of the text field.
    ///   - unit: The unit of the value.
    init(duration: Binding<Double>, formatter: NumberFormatter, title: String, unit: String) {
        self._duration = duration
        self.formatter = formatter
        self.title = title
        self.unit = unit
    }
    
    /// The body of the view.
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

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// A preview provider for DecNumTextFieldView.
struct DecNumTextField_Previews: PreviewProvider {

    /// The previews for DecNumTextFieldView.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for DecNumTextFieldView.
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
    
    /// A structure representing the state for DecNumTextFieldView preview.
    struct DecNumTextFieldPreviewState {
        /// The duration value for the text field in preview.
        var duration = Double(5)
    }
}
#endif
