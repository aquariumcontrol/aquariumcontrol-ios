//
//  InfoView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 23.09.23.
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

struct InfoView: View {
    // Optional property to override version for testing/snapshots
    var fixedVersionString: String? = nil
    
    // Computed property to fetch version from Info.plist
    private var appVersion: String {
        // If a fixed string is provided (e.g. for snapshots), use it
        if let fixed = fixedVersionString {
            return fixed
        }
        
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "Unknown"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "Unknown"
        return "Version: \(version) (Build \(build))"
    }
    
    var body: some View {
        VStack {
            Text("Aquarium Controller").font(.headline)
            Text(appVersion)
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
                InfoView(fixedVersionString: "Version: 1.1")
            }
        )
    }
    
    struct InfoPreviewState {
        var dummy = Int(0)
    }
}
#endif
