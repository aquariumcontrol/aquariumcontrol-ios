//
//  FeedProfilePhaseContainer.swift
//  AquariumControl
//
//  Created by Uwe Martin on 23.05.26.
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

import Foundation
import SharedAquariumControl

/// A container for a single feed profile phase, including both pause and feed sub-phases.
struct FeedProfilePhaseContainer: Identifiable {
    /// Unique identifier for the phase container.
    var id: UUID { UUID() }
    /// The index of the phase.
    var idx: Int
    /// The pause sub-phase configuration.
    var pause: FeedProfilePhase
    /// The feed sub-phase configuration.
    var feed: FeedProfilePhase
    
    /// Duration of the feed sub-phase.
    var feedDuration: Double {
        get { feed.duration }
        set { feed.duration = newValue }
    }
    /// Whether the skimmer is active during the feed sub-phase.
    var feedSkimmer: Bool {
        get { feed.skimmer }
        set { feed.skimmer = newValue }
    }
    /// Whether main pump 1 is active during the feed sub-phase.
    var feedMainPump1: Bool {
        get { feed.mainPump1 }
        set { feed.mainPump1 = newValue }
    }
    /// Whether main pump 2 is active during the feed sub-phase.
    var feedMainPump2: Bool {
        get { feed.mainPump2 }
        set { feed.mainPump2 = newValue }
    }
    /// Whether auxiliary pump 1 is active during the feed sub-phase.
    var feedAuxPump1: Bool {
        get { feed.auxPump1 }
        set { feed.auxPump1 = newValue }
    }
    /// Whether auxiliary pump 2 is active during the feed sub-phase.
    var feedAuxPump2: Bool {
        get { feed.auxPump2 }
        set { feed.auxPump2 = newValue }
    }
    
    /// Duration of the pause sub-phase.
    var pauseDuration: Double {
        get { pause.duration }
        set { pause.duration = newValue }
    }
    /// Whether the skimmer is active during the pause sub-phase.
    var pauseSkimmer: Bool {
        get { pause.skimmer }
        set { pause.skimmer = newValue }
    }
    /// Whether main pump 1 is active during the pause sub-phase.
    var pauseMainPump1: Bool {
        get { pause.mainPump1 }
        set { pause.mainPump1 = newValue }
    }
    /// Whether main pump 2 is active during the pause sub-phase.
    var pauseMainPump2: Bool {
        get { pause.mainPump2 }
        set { pause.mainPump2 = newValue }
    }
    /// Whether auxiliary pump 1 is active during the pause sub-phase.
    var pauseAuxPump1: Bool {
        get { pause.auxPump1 }
        set { pause.auxPump1 = newValue }
    }
    /// Whether auxiliary pump 2 is active during the pause sub-phase.
    var pauseAuxPump2: Bool {
        get { pause.auxPump2 }
        set { pause.auxPump2 = newValue }
    }
    
    /// Initializes a new phase container with explicit pause and feed phases.
    /// - Parameters:
    ///   - idx: The index of the phase.
    ///   - pause: The pause sub-phase.
    ///   - feed: The feed sub-phase.
    init(idx: Int, pause: FeedProfilePhase, feed: FeedProfilePhase) {
        self.idx = idx
        self.pause = pause
        self.feed = feed
    }

    /// Initializes a new phase container with detailed properties for both pause and feed sub-phases.
    /// - Parameters:
    ///   - idx: The index of the phase.
    ///   - pauseDuration: Duration of the pause sub-phase.
    ///   - pauseSkimmer: Skimmer state during pause.
    ///   - pauseMainPump1: Main pump 1 state during pause.
    ///   - pauseMainPump2: Main pump 2 state during pause.
    ///   - pauseAuxPump1: Auxiliary pump 1 state during pause.
    ///   - pauseAuxPump2: Auxiliary pump 2 state during pause.
    ///   - feedDuration: Duration of the feed sub-phase.
    ///   - feedSkimmer: Skimmer state during feed.
    ///   - feedMainPump1: Main pump 1 state during feed.
    ///   - feedMainPump2: Main pump 2 state during feed.
    ///   - feedAuxPump1: Auxiliary pump 1 state during feed.
    ///   - feedAuxPump2: Auxiliary pump 2 state during feed.
    init(
        idx: Int,
        pauseDuration: Double,
        pauseSkimmer: Bool,
        pauseMainPump1: Bool,
        pauseMainPump2: Bool,
        pauseAuxPump1: Bool,
        pauseAuxPump2: Bool,
        feedDuration: Double,
        feedSkimmer: Bool,
        feedMainPump1: Bool,
        feedMainPump2: Bool,
        feedAuxPump1: Bool,
        feedAuxPump2: Bool
    ) {
        self.idx = idx
        self.pause = FeedProfilePhase(
            duration: pauseDuration,
            skimmer: pauseSkimmer,
            mainPump1: pauseMainPump1,
            mainPump2: pauseMainPump2,
            auxPump1: pauseAuxPump1,
            auxPump2: pauseAuxPump2,
            isPause: true,
            idx: Int32(idx)
        )
        self.feed = FeedProfilePhase(
            duration: feedDuration,
            skimmer: feedSkimmer,
            mainPump1: feedMainPump1,
            mainPump2: feedMainPump2,
            auxPump1: feedAuxPump1,
            auxPump2: feedAuxPump2,
            isPause: false,
            idx: Int32(idx)
        )
    }

    #if DEBUG
    /// Creates a mock phase container for testing and previews.
    /// - Parameter idx: The index for the mock phase.
    /// - Returns: A `FeedProfilePhaseContainer` with sample data.
    static func mock(idx: Int) -> FeedProfilePhaseContainer {
        return FeedProfilePhaseContainer(
            idx: idx,
            pauseDuration: 60,
            pauseSkimmer: true,
            pauseMainPump1: true,
            pauseMainPump2: true,
            pauseAuxPump1: false,
            pauseAuxPump2: false,
            feedDuration: 300,
            feedSkimmer: false,
            feedMainPump1: false,
            feedMainPump2: false,
            feedAuxPump1: true,
            feedAuxPump2: true
        )
    }
    #endif

}
