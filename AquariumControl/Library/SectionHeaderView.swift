//
//  SectionHeaderView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 30.09.23.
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

/// A view that displays a section header with a toggle button to show or hide content.
struct SectionHeaderView: View {
  // inspired by https://ondrej-kvasnovsky.medium.com/how-to-make-a-collapsable-and-expandable-list-in-swiftui-c968c479ee14
    
  /// The title displayed in the header.
  @State var title: String
  /// A binding to a Boolean value that determines whether the section is expanded or collapsed.
  @Binding var isOn: Bool
  
  /// The content and behavior of the view.
  var body: some View {
    Button(action: {
      withAnimation {
        isOn.toggle()
      }
    }, label: {
      if isOn {
        Text("Hide")
      } else {
        Text("Show")
      }
    })
    .font(Font.caption)
    .foregroundColor(.accentColor)
    .frame(maxWidth: .infinity, alignment: .trailing)
    .overlay(
      Text(title),
      alignment: .leading
    )
  }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// Previews for the `SectionHeaderView`.
struct SectionHeader_Previews: PreviewProvider {

    /// The previews to display.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for previewing.
    static var snapshots: PreviewSnapshots<SectionHeaderPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "SectionHeaderView - standard", state: SectionHeaderPreviewState()),
            ],
            configure: { state in
                SectionHeaderView(
                    title: "Title",
                    isOn: .constant(state.isOn)
                )
            }
        )
    }
    
    /// State used for previewing the section header.
    struct SectionHeaderPreviewState {
        /// A Boolean value that determines whether the section is expanded or collapsed in the preview.
        var isOn = Bool(true)
    }
}
#endif
