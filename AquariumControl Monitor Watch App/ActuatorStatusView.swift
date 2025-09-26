//
//  StatusIndicatorView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.09.25.
//

import SwiftUI

struct ActuatorStatusIndicatorView: View {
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
    ActuatorStatusIndicatorView(imageName: "fanblades", status: nil)
}

#Preview("Data available - Actuator is OFF") {
    ActuatorStatusIndicatorView(imageName: "fanblades", status: false)
}

#Preview("Data avilable - Actuator is ON") {
    ActuatorStatusIndicatorView(imageName: "fanblades", status: true)
}
