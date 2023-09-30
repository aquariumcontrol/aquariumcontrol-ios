//
//  BallingAdjustDosing.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.08.23.
//

import SwiftUI

struct BallingAdjustDosingView: View {
    @Binding var ballingSetVal: BallingSetVal
    var serverProfile: ServerProfile?
    
    var body: some View {
        VStack {
            Text("Balling Mineral Dosing Configuration")
                .font(.title)
                .padding()
            Text(ballingSetVal.label)
                .font(.title2)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            VStack {
                let dosingSpeedString = String(format: "%.2f", ballingSetVal.dosingSpeed)
                Text("Dosing Speed (ml/s): \(dosingSpeedString)")
                    .frame(maxWidth: .infinity, alignment: .leading)
                Slider(value: $ballingSetVal.dosingSpeed, in: 0.0...5.0)
                Text("This is the speed of the pump. It is not controlled.")
                    .font(.caption)
            }
            .padding()
            VStack {
                let dosingVolumeString = String(format: "%.2f", ballingSetVal.dosingVolume)
                Text("Dosing Volume (ml/h): \(dosingVolumeString)")
                    .frame(maxWidth: .infinity, alignment: .leading)
                Slider(value: $ballingSetVal.dosingVolume, in: 0.0...5.0)
            }
            .padding()
            Button("Set new values")
            {
                //print("BallingAdjustDosing: setting new values")
                _ = BallingPostData(serverProfile: serverProfile, ballingSetVal: ballingSetVal)
            }
            .buttonStyle(.bordered)
        }
        .padding()
    }
}

