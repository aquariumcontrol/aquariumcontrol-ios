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

struct FeedProfilePhase: Identifiable, Codable, Hashable {
    // Unique ID for SwiftUI Lists
    var id: UUID { UUID() }
    
    // Properties (Using Int for duration to match the Decoder logic)
    var pauseDuration: Double
    var pauseSkimmer: Bool
    var pauseMainPump1: Bool
    var pauseMainPump2: Bool
    var pauseAuxPump1: Bool
    var pauseAuxPump2: Bool
    
    var feedDuration: Double
    var feedSkimmer: Bool
    var feedMainPump1: Bool
    var feedMainPump2: Bool
    var feedAuxPump1: Bool
    var feedAuxPump2: Bool
   
}
