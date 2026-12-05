//
//  TopicDetailView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.07.23.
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

/// A view that displays the detail information for a specific topic.
struct TopicDetailView: View {
    /// The topic to display details for.
    let topic: Topic
    /// The navigation model for managing the topic's navigation state.
    @Environment(TopicNavigationModel.self) var topicNavigationModel

    /// The content and behavior of the view.
    var body : some View {
        Text(topic.name)
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// Previews for the TopicDetailView.
struct TopicDetail_Previews: PreviewProvider {
    /// The previews to display.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for previewing different topic states.
    static var snapshots: PreviewSnapshots<Topic> {
        PreviewSnapshots(
            configurations: [
                .init(name: "TopicDetailView - standard", state: Topic(name : "Preview", image: ""))
            ],
            configure: { state in
                TopicDetailView(topic: state)
                    .environment(TopicNavigationModel())
            }
        )
    }
}
#endif
