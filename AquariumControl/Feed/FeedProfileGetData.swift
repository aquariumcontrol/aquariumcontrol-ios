//
//  FeedProfileGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.09.23.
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
class FeedProfileGetData: FeedProfileDataProvider {
    var feedProfileData: [FeedProfileContainer] = []
    
    private let serverProfile: ServerProfile?
    
    init(serverProfile: ServerProfile?) {
        self.serverProfile = serverProfile
    }
    
    func loadData() async {
        guard let serverProfile = self.serverProfile else {
            print("FeedProfileGetData: Invalid server profile.")
            return
        }
        
        do {
            // Updated call to match the API structure:
            // 1. subPage defaults to "api.php" inside GetData
            // 2. We pass the specific action "load_feed_profiles"
            let fetchedData = try await GetData().decodedAsync(
                [FeedProfileContainer].self,
                serverProfile: serverProfile,
                action: "load_feed_profiles"
            )
            
            self.feedProfileData = fetchedData
            
        } catch {
            print("FeedProfileGetData: Error loading data: \(error)")
        }
    }
}
