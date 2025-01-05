//
//  DecNumTextField.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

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
