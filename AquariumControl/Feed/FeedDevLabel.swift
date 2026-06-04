//
//  FeedDevLabel.swift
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
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONENFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import Foundation

/// An enumeration of labels used for devices and states in the feed profile views.
enum FeedDevLabel: String {
    /// Label for main pump 1.
    case MainPump1 = "Main pump 1"
    /// Label for main pump 2.
    case MainPump2 = "Main pump 2"
    /// Label for auxiliary pump 1.
    case AuxPump1 = "Aux. pump 1"
    /// Label for auxiliary pump 2.
    case AuxPump2 = "Aux. pump 2"
    /// Label for the feeder.
    case Feeder = "Feeder"
    /// Label for the skimmer.
    case Skimmer = "Skimmer"
    /// Label for the ON state.
    case On = "ON"
    /// Label for the OFF state.
    case Off = "OFF"
    /// Label for seconds.
    case Seconds = "s"
}
