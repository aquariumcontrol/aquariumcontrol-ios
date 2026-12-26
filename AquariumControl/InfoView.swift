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

/// A view that displays information about the application, including its version and legal disclaimers.
// [impl->SW_REQ__ios__ui_info_view]
struct InfoView: View {
    /// An optional property to override the version string, primarily for testing or snapshots.
    var fixedVersionString: String? = nil
    
    /// A computed property that fetches the application version and build number from Info.plist.
    private var appVersion: String {
        // If a fixed string is provided (e.g. for snapshots), use it
        if let fixed = fixedVersionString {
            return fixed
        }
        
        let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "Unknown"
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "Unknown"
        return "Version: \(version) (Build \(build))"
    }
    
    /// The content and behavior of the view.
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

/// Previews for `InfoView`.
struct Info_Previews: PreviewProvider {
    /// The previews to be displayed.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for previewing.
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
    
    /// The state used for previews.
    struct InfoPreviewState {
        /// A dummy property for the preview state.
        var dummy = Int(0)
    }
}
#endif
