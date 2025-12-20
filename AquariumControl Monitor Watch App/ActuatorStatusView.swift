//
//  ActuatorStatusView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.09.25.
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

struct ActuatorStatusView: View {
    let imageName: String
    let status: Bool?
    
    var body: some View {
        VStack {
            Image(systemName: imageName)
            if let status = status {
                if status {
                    Text("ON")
                } else {
                    Text("OFF")
                }
            } else {
                Text("N/A")
            }
        }
    }
}

#Preview("iPhone not reachable") {
    ActuatorStatusView(imageName: "fanblades", status: nil)
}

#Preview("Data available - Actuator is OFF") {
    ActuatorStatusView(imageName: "fanblades", status: false)
}

#Preview("Data available - Actuator is ON") {
    ActuatorStatusView(imageName: "fanblades", status: true)
}
