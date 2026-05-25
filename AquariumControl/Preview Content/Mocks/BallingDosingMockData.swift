//
//  BallingDosingMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 15.10.23.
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
#if DEBUG
import Foundation
import Observation
@testable import AquariumControl

@Observable
@MainActor
class BallingDosingMockData: BallingDosingDataProvider {
    var ballingDosingData: [BallingSetVal]
    
    func loadData() async {
        // do nothing
    }
    
    init() {
        ballingDosingData = [BallingSetVal]()
        
        ballingDosingData.append(BallingSetVal(pumpId: 1, volume: 2.0, label: "PvLbl1"))
        ballingDosingData.append(BallingSetVal(pumpId: 2, volume: 2.1, label: "PvLbl2"))
        ballingDosingData.append(BallingSetVal(pumpId: 3, volume: 2.2, label: "PvLbl3"))
    }
}
#endif
