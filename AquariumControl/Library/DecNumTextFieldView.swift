//
//  DecNumTextField.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
//

import SwiftUI

struct DecNumTextFieldView: View {
    @Binding var duration: Double
    private let formatter: NumberFormatter
    private let title: String
    private let unit: String
    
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
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.trailing)
        }
        .padding()
    }
}

/*
struct DecNumTextField_Previews: PreviewProvider {
    static var previews: some View {
        DecNumTextField()
    }
}
*/
