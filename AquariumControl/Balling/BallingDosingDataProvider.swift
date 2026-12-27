//
//  BallingDosingDataProvider.swift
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

import Foundation
import Observation

/// A protocol that defines the data provider for Balling dosing.
@MainActor
protocol BallingDosingDataProvider: AnyObject, Observable {
    /// The current Balling dosing data.
    var ballingDosingData: [BallingSetVal] { get set }
    
    /// Loads the Balling dosing data asynchronously.
    func loadData() async
    
    /// Updates a Balling dosing profile asynchronously.
    /// - Parameter ballingSetVal: The Balling dosing value to update.
    /// - Throws: An error if the update fails.
    func updateProfile(ballingSetVal: BallingSetVal) async throws
    
    /// Executes a Balling dosing profile immediately on the controller.
    /// - Parameter pumpId: The pump ID of the Balling profile to execute.
    /// - Throws: An error if dispatching the execution command fails.
    func executeProfile(pumpId: Int) async throws
}
