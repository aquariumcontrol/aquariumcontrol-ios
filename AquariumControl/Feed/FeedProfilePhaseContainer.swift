//
//  FeedProfilePhase.swift
//  AquariumControl
//
//  Created by Uwe Martin on 05.09.23.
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

struct FeedProfilePhaseContainer: Identifiable/*, Codable, Hashable*/ {
    // Unique ID for SwiftUI Lists
    var id: UUID { UUID() }

    var idx: Int
    
    var pause: FeedProfilePhase
    
    var feed: FeedProfilePhase
    
    // Computed property satisfies protocol without taking up memory
    var feedDuration: Double {
        get {
            return feed.duration
        }
        set {
            feed.duration = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var feedSkimmer: Bool {
        get {
            return feed.skimmer
        }
        set {
            feed.skimmer = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var feedMainPump1: Bool {
        get {
            return feed.mainPump1
        }
        set {
            feed.mainPump1 = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var feedMainPump2: Bool {
        get {
            return feed.mainPump2
        }
        set {
            feed.mainPump2 = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var feedAuxPump1: Bool {
        get {
            return feed.auxPump1
        }
        set {
            feed.auxPump1 = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var feedAuxPump2: Bool {
        get {
            return feed.auxPump2
        }
        set {
            feed.auxPump2 = newValue
        }
    }
    
    // Computed property satisfies protocol without taking up memory
    var pauseDuration: Double {
        get {
            return pause.duration
        }
        set {
            pause.duration = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var pauseSkimmer: Bool {
        get {
            return pause.skimmer
        }
        set {
            pause.skimmer = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var pauseMainPump1: Bool {
        get {
            return pause.mainPump1
        }
        set {
            pause.mainPump1 = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var pauseMainPump2: Bool {
        get {
            return pause.mainPump2
        }
        set {
            pause.mainPump2 = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var pauseAuxPump1: Bool {
        get {
            return pause.auxPump1
        }
        set {
            pause.auxPump1 = newValue
        }
    }

    // Computed property satisfies protocol without taking up memory
    var pauseAuxPump2: Bool {
        get {
            return pause.auxPump2
        }
        set {
            pause.auxPump2 = newValue
        }
    }
    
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
}
