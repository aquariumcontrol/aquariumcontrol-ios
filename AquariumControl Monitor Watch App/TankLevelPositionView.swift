//
//  TankLevelPositionView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.09.25.
//

import SwiftUI

struct TankLevelPositionView: View {
    let status: Bool?
    
    var body: some View {
        VStack {
            if let status = status {
                if status {
                    Image(systemName: "level.fill")
                } else {
                    Image(systemName: "level")
                }
            } else {
                Text("N/A")
            }
        }
    }
}

#Preview("iPhone not reachable") {
    TankLevelPositionView(status: nil)
}

#Preview("Data available - Tank level is LOW") {
    TankLevelPositionView(status: false)
}

#Preview("Data available - Tank level is HIGH") {
    TankLevelPositionView(status: true)
}
