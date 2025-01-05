//
//  BallingAdjustDosing.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.08.23.
//

import SwiftUI

struct BallingAdjustDosingView<ViewModelServerProfileData>: View where ViewModelServerProfileData: ServerProfileDataProvider {
    @Binding var ballingSetVal: BallingSetVal
    @State private var showExecutionAlertNotification = Bool(false)
    @EnvironmentObject var serverProfileData: ViewModelServerProfileData

    var body: some View {
        VStack {
            Text("Balling Mineral Dosing Configuration")
                .font(.title)
                .padding()
                .font(.title2)
            Text(ballingSetVal.label)
                .fontWeight(.bold)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            VStack {
                let dosingVolumeString = String(format: "%.2f", ballingSetVal.dosingVolume)
                Text("Dosing Volume (ml/h): \(dosingVolumeString)")
                    .frame(maxWidth: .infinity, alignment: .leading)
                Slider(value: $ballingSetVal.dosingVolume, in: 0.0...5.0)
            }
            .padding()
            Button("Set new value")
            {
                _ = BallingPostData(serverProfile: serverProfileData.serverProfileSelection, ballingSetVal: ballingSetVal)
                showExecutionAlertNotification = true
            }
            .buttonStyle(.bordered)
            .alert("Updated Balling dosing control parameters", isPresented: $showExecutionAlertNotification) {
                // giving feedback to user that something happened
                Button("OK", role: .cancel) { }
            }
        }
        .padding()
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct BallingAdjustDosing_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<BallingSetVal> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "BallingAdjustDosing - standard",
                    state: BallingSetVal(pumpId: 1, dosingVolume: 0.5, label: "PvLbl")
                )
            ],
            configure: { state in
                BallingAdjustDosingView<ServerProfileMockData>(
                    ballingSetVal: .constant(state)
                ).environmentObject(ServerProfileMockData())
            }
        )
    }
}
#endif
