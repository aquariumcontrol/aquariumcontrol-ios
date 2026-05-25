//
//  RefillStateMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.05.26.
//
//  Mock data for preview/test cases

/*
 * Copyright 2026 Uwe Martin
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
#if DEBUG
import Foundation
import SharedAquariumControl
@testable import AquariumControl

@Observable
@MainActor
class RefillStateMockData: RefillStateDataProvider {
    var refillState: SharedAquariumControl.RefillState
    

    init(mockRefillState: SharedAquariumControl.RefillState) {
        refillState = mockRefillState
    }
    
    /// Conformance to ScheduleDataProvider protocol
    func loadData() async {
        // No-op for mock data: properties are already initialized in init()
    }
}
#endif

