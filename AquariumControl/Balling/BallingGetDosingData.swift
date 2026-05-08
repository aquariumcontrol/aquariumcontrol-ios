//
//  BallingGetDosingData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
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
import Observation

@Observable
@MainActor
class BallingGetDosingData: BallingDosingDataProvider {
    var ballingDosingData: [BallingSetVal] = []
    
    private let serverProfile: ServerProfile?
       
    init(serverProfile: ServerProfile?) {
        self.ballingDosingData = [BallingSetVal]()
        self.serverProfile = serverProfile
    }
    
    func loadData() async {
        print("BallingGetDosingData: loadData called")
        guard let serverProfile = serverProfile else {
            print("BallingGetDosingData: Invalid server profile.")
            return
        }
               
        do {
            let fetchedData = try await GetData().decodedAsync(
                [BallingSetVal].self,
                serverProfile: serverProfile,
                action: "load_balling_set_vals"
            )
            print("BallingGetDosingData: fetchedData contains \(fetchedData.count) entries")
            self.ballingDosingData = fetchedData
        } catch {
            print("BallingGetDosingData: Error loading data: \(error)")
        }
    }
}
