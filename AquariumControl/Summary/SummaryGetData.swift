//
//  SummaryGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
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
import Combine

@MainActor class SummaryGetData: SummaryDataProvider {
    @Published var tableData: SummaryData
    
    // Hold a reference to the data provider to access the current selection dynamically
    var serverProfileData: ServerProfileData?
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        self.tableData = SummaryData()
        
        // Listen for requests coming from the Watch via the Manager
        NotificationCenter.default.publisher(for: .requestSummaryUpdate)
                    .sink { [weak self] _ in
                        Task { await self?.loadData() }
                    }
                    .store(in: &cancellables)
    }
    
    func loadData() async {
        // Dynamically retrieve the currently selected profile
        guard let serverProfile = serverProfileData?.serverProfileSelection else {
            print("SummaryGetData: No server profile selected.")
            return
        }
        print("SummaryGetData: loadData")

        do {
            let fetchedData = try await GetData().decodedAsync(
                SummaryData.self,
                serverProfile: serverProfile, //
                action: "load_overview_signals"
            )
            
            self.tableData = fetchedData
            
            // Sync with Watch automatically on every successful fetch
            WatchConnectivityManager.shared.pushSummaryToWatch(data: fetchedData)
            
        } catch {
            print("SummaryGetData: Error: \(error)")
        }
    }
}
