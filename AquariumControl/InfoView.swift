//
//  InfoScreen.swift
//  AquariumControl
//
//  Created by Uwe Martin on 23.09.23.
//

import PreviewSnapshots
import SwiftUI

struct InfoView: View {
    var body: some View {
        VStack {
            Text("Aquarium Controller").font(.headline)
            Text("Version: pre-alpha")
            Text("This software comes with no warranty.")
            Text("Usage at your own risk.")
        }.multilineTextAlignment(.center)
    }
}

#if arch(arm64)
struct Info_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<InfoPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(
                    name: "Info - standard",
                    state: InfoPreviewState()
                )
            ],
            configure: { state in
                InfoView()
            }
        )
    }
    
    struct InfoPreviewState {
        var dummy = Int(0)
    }
}
#endif
