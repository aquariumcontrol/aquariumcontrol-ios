//
//  HeatingControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//

import SwiftUI

struct HeatingControl: View {
    @EnvironmentObject var serverProfileData: ServerProfileData
    @ObservedObject var heatingGetControlData: HeatingGetControlData
    var body: some View {
        VStack {
            if (heatingGetControlData.heatingControlData.isEmpty) {
                Text("Error: Could not retrieve set values.")
            }
            else {
                let heatingControlParameters = heatingGetControlData.heatingControlData.first!
                Text("Switch off temperature=\(heatingControlParameters.heatingSwitchOffTemp)")
                Text("Switch on temperature=\(heatingControlParameters.heatingSwitchOnTemp)")
            }
        }
    }
}

struct HeatingControl_Previews: PreviewProvider {
    static var previews: some View {
        HeatingControl(heatingGetControlData: HeatingGetControlData(serverProfile: ServerProfile()))
    }
}
