//
//  InfoScreen.swift
//  AquariumControl
//
//  Created by Uwe Martin on 23.09.23.
//

import SwiftUI

struct InfoView: View {
    var body: some View {
        VStack {
            Text("Aquarium Controller").font(.headline)
            Text("Version: 1.1")
            Text("This software comes with no warranty.")
            Text("Usage at your own risk.")
            Spacer()
            Text("Demonstration Video")
            .onTapGesture {
                guard let youtubeURL = URL(string: "https://youtu.be/TI59Z_V8Q-A") else { return }
                UIApplication.shared.open(youtubeURL)
            }
            .underline()
        }.multilineTextAlignment(.center)
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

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
