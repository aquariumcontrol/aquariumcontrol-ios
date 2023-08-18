//
//  RefillControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.08.23.
//

import SwiftUI

struct RefillControl: View {
    @ObservedObject var serverProfileData: ServerProfileData

    var body: some View {
        VStack {
            Text("Refill Control").font(.largeTitle)
            Button("View refill events of last 24h") {
                print("Refill events 24h")
            }
            .buttonStyle(.bordered)

            Button("View refill events of last 7 days") {
                print("Refill events 7 days")
            }
            .buttonStyle(.bordered)

            Button("Start refill control") {
                print("Start refill control")
            }
            .buttonStyle(.bordered)

            Button("Stop refill control") {
                print("Stop refill control")
            }
            .buttonStyle(.bordered)

            Button("Reset errors") {
                print("Reset errors")
            }
            .buttonStyle(.bordered)
        }
    }
}

struct RefillControl_Previews: PreviewProvider {
    static var previews: some View {
        RefillControl(serverProfileData: ServerProfileData())
    }
}
